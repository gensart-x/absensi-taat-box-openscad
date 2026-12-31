import * as THREE from 'three';
import { OrbitControls } from 'three/addons/controls/OrbitControls.js';
import { STLLoader } from 'three/addons/loaders/STLLoader.js';

const el = id => document.getElementById(id);
const host = el('viewport');
const scene = new THREE.Scene();
const camera = new THREE.PerspectiveCamera(35, 1, 0.05, 10000);
camera.up.set(0, 0, 1);
const renderer = new THREE.WebGLRenderer({antialias: true, alpha: true});
renderer.setPixelRatio(Math.min(devicePixelRatio, 2));
host.append(renderer.domElement);
const orbit = new OrbitControls(camera, renderer.domElement);
const draw = () => renderer.render(scene, camera);
orbit.addEventListener('change', draw);
function resize() {
  renderer.setSize(host.clientWidth, host.clientHeight);
  camera.aspect = host.clientWidth / Math.max(host.clientHeight, 1);
  camera.updateProjectionMatrix();
  draw();
}
new ResizeObserver(resize).observe(host);
resize();
scene.add(new THREE.AmbientLight(0xffffff, 1.65));
const key = new THREE.DirectionalLight(0xfff6df, 2.3);
key.position.set(-1, 2, 3);
scene.add(key);
const root = new THREE.Group();
scene.add(root);
const layers = {};
for (const id of ['body', 'cover', 'pcb']) {
  const layer = layers[id] = new THREE.Group();
  root.add(layer);
  el(id).onchange = () => { layer.visible = el(id).checked; draw(); };
}
const loader = new STLLoader();
const missing = [];
async function mesh(group, file, color) {
  try {
    if (typeof file !== 'string' || !file) throw Error();
    const base = new URL('./models/', import.meta.url);
    const url = new URL(file, base);
    if (!url.href.startsWith(base.href)) throw Error();
    const geometry = await loader.loadAsync(url.href);
    geometry.computeBoundingSphere();
    if (!geometry.attributes.position.count || !Number.isFinite(geometry.boundingSphere.radius)) throw Error();
    const tint = Array.isArray(color) ? new THREE.Color(...color) : color;
    group.add(new THREE.Mesh(geometry, new THREE.MeshStandardMaterial({color: tint ?? '#2f8271', roughness: 0.72})));
  } catch { missing.push(file || 'STL'); }
}
const groups = new Map();
async function components() {
  try {
    const res = await fetch('./models/manifest.json');
    if (!res.ok) throw Error();
    const entries = await res.json();
    for (const {id, label, parts} of entries) {
      if (!Array.isArray(parts)) { missing.push(label || 'PCB'); continue; }
      const group = new THREE.Group();
      await Promise.all(parts.map(p => mesh(group, p.file, p.color)));
      if (!group.children.length) continue;
      layers.pcb.add(group);
      groups.set(String(id), group);
      el('focus').add(new Option(label || id, id));
    }
  } catch { missing.push('manifest.json'); }
}
function frame(object) {
  const box = new THREE.Box3().setFromObject(object);
  if (box.isEmpty()) return;
  const sphere = box.getBoundingSphere(new THREE.Sphere());
  const halfAngle = THREE.MathUtils.degToRad(camera.fov / 2);
  const limit = Math.min(halfAngle, Math.atan(Math.tan(halfAngle) * camera.aspect));
  orbit.target.copy(sphere.center);
  camera.position.copy(orbit.target).addScaledVector(new THREE.Vector3(-0.23, 1, 0.25).normalize(), 1.08 * sphere.radius / Math.sin(limit));
  orbit.update(); draw();
}
function selectComponent() {
  const group = groups.get(el('focus').value);
  for (const g of groups.values()) g.visible = !group || g === group;
  for (const id of Object.keys(layers)) {
    el(id).checked = !el(id).disabled && (id === 'pcb' || (!group && id === 'body'));
    layers[id].visible = el(id).checked;
  }
  frame(group || root);
}
el('status').textContent = 'Memuat geometri rakitan…';
await Promise.all([mesh(layers.body, 'body.stl', '#a1b9b9'), mesh(layers.cover, 'cover.stl', '#829e9e'), components()]);
for (const [id, layer] of Object.entries(layers)) el(id).disabled = !layer.children.length;
el('controls').disabled = Object.values(layers).every(layer => !layer.children.length);
el('focus').disabled = !groups.size;
el('focus').onchange = selectComponent;
el('reset').onclick = () => { el('focus').value = ''; selectComponent(); };
selectComponent();
el('status').textContent = missing.length ? `Tidak dapat memuat: ${missing.join(', ')}. Periksa berkas di folder models dan buka halaman melalui server HTTP.` : `${groups.size} komponen siap diperiksa. Pilih komponen untuk melihatnya secara terpisah.`;
