use wasm_bindgen::prelude::*;
use serde::{Deserialize, Serialize};

#[wasm_bindgen]
extern "C" {
    #[wasm_bindgen(js_namespace = console)]
    fn log(s: &str);
}

#[derive(Serialize, Deserialize)]
pub struct AgentStats {
    pub total: u32,
    pub active: u32,
    pub idle: u32,
    pub error: u32,
}

#[wasm_bindgen(start)]
pub fn main() {
    console_error_panic_hook::set_once();
}

#[wasm_bindgen]
pub fn greet(name: &str) -> String {
    format!("Hello, {}! Welcome to Agent Dashboard.", name)
}

#[wasm_bindgen]
pub fn compute_stats(total: u32, active: u32, idle: u32) -> String {
    let error = total.saturating_sub(active.saturating_add(idle));
    let stats = AgentStats {
        total,
        active,
        idle,
        error,
    };
    serde_json::to_string(&stats).unwrap_or_else(|_| "{}".to_string())
}
