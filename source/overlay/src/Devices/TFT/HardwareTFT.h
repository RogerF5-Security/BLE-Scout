#pragma once

#include "string"

#include "../../USBArmyKnifeCapability.h"
#include "../Storage/HardwareStorage.h"

class HardwareTFT : USBArmyKnifeCapability {
public:
  HardwareTFT();

  virtual void loop(Preferences& prefs);
  virtual void begin(Preferences& prefs);
  void displayPng(HardwareStorage& storage, const std::string& filename);
  void display(const int &x, const int &y, const std::string &str);
  void displayRectangle(const int& x, const int& y, const int& width, const int& height);
  void displayCircle(const int& x, const int& y, const int& radius);
  void displayFilledCircle(const int& x, const int& y, const int& radius);
  void displayLine(const int& x0, const int& y0, const int& x1, const int& y1);
  void setForegroundColor(int color);
  void setBackgroundColor(int color);
  void setTextSize(int size);
  int getTextSize();
  int convertStringToColor(const std::string& color);
  void clearScreen();
  void powerOff();
  void powerOn();
};

namespace Devices
{
    extern HardwareTFT TFT;
};
