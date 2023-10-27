Your **CONFIGURATION** will be saved each time you click the « **Start** » button and **when you close** the KaraFan application.

I've developed this project with **GUI** in mind and it works on your PC :

## 📦 **Prerequisites**

You need to install first :

- [**Python 3.10**](https://www.python.org/downloads/release/python-31011/)  (pyTorch **CUDA** doesn't work yet with 3.11 !)

Be sure to check these options :

![](images/Install_Python_1.png)

![](images/Install_Python_2.png)

## ✅ Installation

1️⃣ Choose a folder on your PC where you wish to store the « KaraFan » project and **go inside it**.

- You can pick any folder you want, but it's better to take the same folder where you store your Google Drive.
- For example, on my PC : I have a folder named « Mon Drive » (in french) that is synchronized with my Google Drive.

2️⃣ Download the [**Latest version**](https://github.com/Captain-FLAM/KaraFan/releases/latest) zip file and unzip it in the folder you've created.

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

4️⃣ Double-click on **KaraFan.pyw** if you have **only** installed **Python 3.10**.

or if you have **several versions** of Python installed execute this command :

```bash
py -3.10 KaraFan.pyw
```

That's it, Enjoy !! 😎

## ✅ How To Update ?

**At the INSTALL step**, if you didn't install **Git** and you didn't **clone the repository**, you will have to download & unzip the source code file again & again each time you want to update the project when a new version is available.

<big><big>- with a command line in a shell :</big></big>

1️⃣ Go inside the folder « KaraFan » and execute the following command :

```bash
py -3.10 -m App.setup
```

What else ... ?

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
