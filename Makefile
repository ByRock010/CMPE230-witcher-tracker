CXX := g++
CXXFLAGS := -std=c++17 -Wall -Wextra -I./src

SRCDIR := src
BUILDDIR := build

# List all .cpp files under src/
SOURCES := \
    $(SRCDIR)/main.cpp \
    $(SRCDIR)/WitcherTracker.cpp \
    $(SRCDIR)/Inventory.cpp \
    $(SRCDIR)/Formula.cpp \
    $(SRCDIR)/FormulaBook.cpp \
    $(SRCDIR)/BestiaryEntry.cpp \
    $(SRCDIR)/Bestiary.cpp \
    $(SRCDIR)/HashMap.cpp

# Automatically convert each .cpp into a corresponding .o in build/
OBJECTS := $(patsubst $(SRCDIR)/%.cpp,$(BUILDDIR)/%.o,$(SOURCES))

# Final executable
TARGET := witchertracker

.PHONY: all clean grade

all: $(TARGET)

# Link all object files into the final executable
$(TARGET): $(OBJECTS)
	$(CXX) $(CXXFLAGS) -o $@ $^

# Compile rule for each .cpp → .o
#   builds build/filename.o from src/filename.cpp
$(BUILDDIR)/%.o: $(SRCDIR)/%.cpp | $(BUILDDIR)
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Make sure build/ directory exists before compiling objects
$(BUILDDIR):
	mkdir -p $(BUILDDIR)

clean:
	rm -rf $(BUILDDIR) $(TARGET)

grade: $(TARGET)
	python3 test/grader.py ./$(TARGET) test-cases
