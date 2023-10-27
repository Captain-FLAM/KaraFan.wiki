You can run KaraFan with [**any Frontends** that support Jupyter widgets](https://github.com/jupyter/jupyter/wiki/Jupyter-Widgets#frontends-that-support-jupyter-widgets)

Your **CONFIGURATION** will be saved each time you click the « **Start** » button.

I've developed this project with **GUI** in mind and it works on your PC :

## 📦 **Prerequisites**

You need to install first :

- [**Python 3.10**](https://www.python.org/downloads/release/python-31011/)  (pyTorch **CUDA** doesn't work yet with 3.11 !)

Be sure to check these options :

![](images/Install_Python_1.png)

![](images/Install_Python_2.png)

## ![Bas Curtiz](images/Team_Bas_Curtiz_mini.png) How to install locally (from scratch) ?

There is a quick video tutorial on **YouTube**  :

### [**How to install locally**](https://www.youtube.com/watch?v=uWJvMzu5EyA) - made by &copy; **Bas Curtiz**

----

## ✅ Installation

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
Win_Install.bat
```

- Linux / Mac :  
  Go to the [PyTorch website](https://pytorch.org/get-started/locally/) to pick the installation command that fits your system.  
  Then, execute in a shell :

```bash
pip3.10 install -r requirements.txt
pip3.10 install -r requirements_PC.txt
```


4️⃣ Install [Visual Studio Code](https://code.visualstudio.com/)

5️⃣ Install the [Jupyter extension](https://marketplace.visualstudio.com/items?itemName=ms-toolsai.jupyter)

6️⃣ Double-click on **VSCode.code-workspace** -> This will open the « KaraFan » project with Visual Studio Code

7️⃣ Open **KaraFan.ipynb** and run this Notebook ... That's it ! 😎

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

## ✅ Update with a command line

**ONLY** if you have **Git** installed !

1️⃣ Go inside the folder « KaraFan » then execute :

```bash
py -3.10 -m App.setup
```

----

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
