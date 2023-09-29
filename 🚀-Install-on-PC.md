You can run KaraFan with [**any Frontends** that support Jupyter widgets](https://github.com/jupyter/jupyter/wiki/Jupyter-Widgets#frontends-that-support-jupyter-widgets)

Your **CONFIGURATION** will be saved each time you click the « **Start** » button.

I've developed this project with **GUI** in mind and it works :

## ✅ on Your PC

### 📦 **Prerequisites**

You need to install first :

- [**Python 3.10**](https://www.python.org/downloads/release/python-31011/)  (pyTorch **CUDA** doesn't work yet with 3.11 !)

If you already have another versions of Python installed, you will have to :

- Be sure to check the option « Install (py) **launcher** for all users »
- Replace the command « python » by « **py -3.10** » in the following instructions.

1️⃣ Choose a folder on your PC where you wish to store the « KaraFan » project and **go inside it**.

- You can pick any folder you want, but it's better to take the same folder where you store your Google Drive.
- For example, on my PC : I have a folder named « Mon Drive » (in french) that is synchronized with my Google Drive.

2️⃣ Install [**Git**](https://git-scm.com/downloads) if you want to benefit of the **Automagic Updates** system.

Then, clone this repository in this folder by using this command line :

```bash
git clone https://github.com/Captain-FLAM/KaraFan.git "KaraFan-master"
```

OR if you **don't want Git**, you can download the **CODE** zip file and unzip it in the folder you've created.

But you will have to download & unzip the zip file again each time you want to update the project when a new version is available.

3️⃣ Install **only once** PyTorch CUDA & the required Python packages :

- Windows :

```bash
Install.bat
```

- Linux / Mac :  
  Go to the [PyTorch website](https://pytorch.org/get-started/locally/) to pick the installation command that fits your system.  
  Then, execute in a shell :

```bash
pip3.10 install -r requirements.txt
pip3.10 install -r requirements_PC.txt
```

### ✅ with Visual Studio **Code**

1️⃣ Install [Visual Studio Code](https://code.visualstudio.com/)

2️⃣ Install the [Jupyter extension](https://marketplace.visualstudio.com/items?itemName=ms-toolsai.jupyter)

3️⃣ Double-click on **VSCode.code-workspace** -> This will open the « KaraFan » project with Visual Studio Code

4️⃣ Run the Notebook ... That's it ! 😎  
(When it asks you to select a python kernel, choose the "**Python 3.10**")

## ✅ How To Update ?

**At the INSTALL step**, if you didn't install **Git** and you didn't **clone the repository**, you will have to download & unzip the source code file again & again each time you want to update the project when a new version is available.

**ELSE :**

### - with Visual Studio **Code**

1️⃣ **After** the Automagic Update, **Restart** the notebook

![Restart VSCode](images/Re-Start_VSCode.png)

2️⃣ Run the Notebook **AGAIN** ... That's it ! 😎

### - with a command line in a shell :

1️⃣ Go inside the folder « KaraFan » and execute the following command :

```bash
python -m App.setup
```

What else ... ?

## ✅ Nothing goes right ?

Take a look at this [**Video Tutorial**](https://www.youtube.com/watch?v=XZAF2rzc2Q4) - Made by one Fan of KaraFan : **Bas Curtiz** - 🥰

----


### ✅ ~~with a command line in a shell :~~

**I will re-integrate in a future version ...**

1️⃣ ~~Go inside the folder « KaraFan » then execute :~~

To update, **ONLY** if you have Git installed :

```bash
python -m App.setup
```

To see all options and parameters :

```bash
python -m App.inference --help
```

**Examples of use :**

To use « Config_PC.ini » instead of specifying all options in command line :  
(You **still need** to specify the input files or songs folder)

```bash
python -m App.inference --input song1.mp3 song2.flac song3.wav --use_config
```

Use it with specific options :

```bash
python -m App.inference --input song1.mp3 song2.flac song3.wav --output Results --output_format MP3 --overlap_MDX 0.25 --chunk_size 500000 --DEBUG --GOD_MODE
```

## 📂 STRUCTURE

After installation, you'll find new folders at the root of your Google Drive with the following structure :

| Folder | Function |
| ------ | -------- |
| / KaraFan-master | For **local** install or if you are a Colab **Developer** |
| / KaraFan_user | where config files are saved |
| / KaraFan_user / Models | Where all the models are stored |
| / KaraFan_user / Multi_Song | If you want to test SDR with your own recipes |
| / Music | Here you can put your audio files (or choose another one) |
| / Results | Here you will find your extracted audio files (or another one) |

~

----
