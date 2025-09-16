# Prerequisites
Make sure you have [STM32CubeIDE](https://www.st.com/en/development-tools/stm32cubeide.html) / [STM32CubeCLT](https://www.st.com/en/development-tools/stm32cubeclt.html) archives at the location you are building docker images at.

# Build
```bash
docker build -f builder-cubeide.dockerfile .
docker build -f builder-cubeclt.dockerfile .
```
