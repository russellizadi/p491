<script>
  import ShaderCanvas from './lib/ShaderCanvas.svelte';
  import Controls from './lib/Controls.svelte';

  let params = {
    param1: 0.5,
    param2: 0.5,
    param3: 0.5,
    param4: 0.5,
    param5: 0.5,
    param6: 0.5,
    param7: 0.5,
    param8: 0.5,
    param9: 0.5,
    param10: 0.5
  };
  
  let image = null;
</script>

<main>
  <ShaderCanvas {params} {image} />
  <Controls bind:params bind:image />
</main>

<style>
  :global(body) {
    margin: 0;
    padding: 0;
    overflow: hidden;
    background: black;
  }
</style>
