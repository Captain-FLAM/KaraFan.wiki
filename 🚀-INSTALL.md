You can run KaraFan with any [Frontends that support Jupyter widgets](https://github.com/jupyter/jupyter/wiki/Jupyter-Widgets#frontends-that-support-jupyter-widgets)

Your **CONFIGURATION** will be saved each time you click the « **Start** » button.

I've developed this project with **GUI** in mind and it works :

## ✅ on Google Colab

1️⃣ Go there : [![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/Captain-FLAM/KaraFan/blob/master/KaraFan.ipynb)

and **copy** this Colab notebook on your Google Drive.  
(Menu > File > Save a copy on Drive)

2️⃣ Run your Colab Notebook and authorize the access to your Google Drive ... That's it ! 😎

**IMPORTANT** :  
If the **system disconnects** while saving an audio file, you will need to delete this file before restarting Colab, as the saved file may be incomplete !!  
And especially if the "**GOD Mode**" is activated !

----

## ✅ on Your PC

### 📦 **Prerequisites**

You need to install first :

- [**Python 3.10**]()  (Torch CUDA doesn't work yet with 3.11 !)
- PyTorch CUDA


### ✅ with Visual Studio **Code**

1️⃣ Install the Jupyter extension from Microsoft in VS Code

2️⃣ Choose a folder on your PC where you wish to store the « KaraFan » project and **go inside it**.

- You can pick any folder you want, but it's better to take the same folder where you store your Google Drive.
- For example, on my PC : I have a folder named « Mon Drive » (in french) that is synchronized with my Google Drive.

3️⃣ Clone this repository in this folder by using the command line :

```bash
git clone https://github.com/Captain-FLAM/KaraFan.git
```

Or if you don't have **Git** installed, you can download the zip file and unzip it in the folder you created.

But you will have to download & unzip the zip file again each time you want to update the project when a new version is available.

4️⃣ Install **only once** PyTorch CUDA :

- Windows :

```bash
Install.bat
```

- Linux / Mac :  
  Go to the [PyTorch website](https://pytorch.org/get-started/locally/) to pick the installation command that fits your system.

5️⃣ Install **Git** if you want to benefit from the **Automagic Updates** system.

6️⃣ Run the Notebook ... That's it ! 😎

### ✅ with a command line in a shell :

Follow the steps 2️⃣ , 3️⃣ , 4️⃣ , 5️⃣ as for Visual Studio Code.

6️⃣ Go inside the folder « KaraFan » and execute the following command to install all the required Python packages :

```bash
py -3.10 -m App.setup
or
python -m App.setup
```

(this command **works also to automagic update** the project with Git on Windows, Linux & Mac)

**Examples of usage :**

```bash
py -3.10 -m App.inference --help
or
python -m App.inference --help
```

Use « Config_PC.ini » instead of specifying all options in command line :  
(You **still need** to specify the input files or songs folder)

```bash
python -m App.inference --input song1.mp3 song2.flac song3.wav --use_config
```

Use specific options with command line :

```bash
python -m App.inference --input song1.mp3 song2.flac song3.wav --output Results --output_format MP3 --overlap_MDX 0.25 --chunk_size 500000 --DEBUG --GOD_MODE
```

## 📂 STRUCTURE

After installation, you'll find new folders at the root of your Google Drive with the following structure :

| Folder             | Function                                                  |
| ------------------ | --------------------------------------------------------- |
| / KaraFan          | (the root)                                                |
| / KaraFan / App    | This is the main Application                              |
| / KaraFan / Models | Where all the models are stored                           |
| / Music            | Here you can put your audio files (or choose another one) |
| / Results          | Here you will find your extracted audio files (or another one) |

~

----
