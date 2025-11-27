<script>
  export let params = {};
  export let image = null;

  // Keeping the handler in case we want to re-enable or add drag-n-drop later
  function handleImageUpload(e) {
    const file = e.target.files[0];
    if (file) {
      const reader = new FileReader();
      reader.onload = (e) => {
        image = e.target.result;
      };
      reader.readAsDataURL(file);
    }
  }
</script>

<div class="controls-container">
  <div class="sliders-row">
    {#each Array(10) as _, i}
      <div class="control-group">
        <div class="slider-wrapper">
            <input 
                type="range" 
                id={`param${i+1}`} 
                min="0" 
                max="1" 
                step="0.01" 
                bind:value={params[`param${i+1}`]} 
            />
        </div>
      </div>
    {/each}
  </div>
</div>

<style>
  .controls-container {
    position: fixed;
    bottom: 20px;
    left: 50%;
    transform: translateX(-50%);
    display: flex;
    align-items: flex-end;
    z-index: 10;
  }

  .sliders-row {
    display: flex;
    gap: 5px; /* Reduced gap */
  }

  .control-group {
    display: flex;
    flex-direction: column;
    align-items: center;
  }

  .slider-wrapper {
    height: 100px;
    display: flex;
    align-items: center;
    justify-content: center;
    width: 20px; /* Constrain width to keep them close */
  }

  input[type="range"] {
    -webkit-appearance: none;
    width: 100px; /* Length of the slider */
    height: 2px; /* Thinner track */
    background: transparent; /* Invisible track */
    outline: none;
    border-radius: 2px;
    transform: rotate(-90deg);
    cursor: pointer;
  }

  input[type="range"]::-webkit-slider-thumb {
    -webkit-appearance: none;
    width: 10px;
    height: 10px;
    border-radius: 50%;
    background: rgba(255, 255, 255, 0.8);
    cursor: pointer;
    transition: transform 0.1s, background 0.1s;
  }

  input[type="range"]::-webkit-slider-thumb:hover {
    transform: scale(1.2);
    background: white;
  }
</style>
