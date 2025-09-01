import React from "react";
import Plot from "react-plotly.js";

function Chart() {
  return (
    <Plot
      data={[
        {
          x: ["2023-01-01", "2023-01-02"],
          y: [100, 105],
          type: "scatter",
          mode: "lines+markers",
          marker: { color: "blue" },
        },
      ]}
      layout={{ title: "Sample Market Data" }}
    />
  );
}

export default Chart;
