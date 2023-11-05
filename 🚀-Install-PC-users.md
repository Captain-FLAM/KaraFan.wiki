Your **CONFIGURATION** will be saved each time you click the « **Start** » button and **when you close** the KaraFan application.

I've developed this project with **GUI** in mind and it works on your PC !

## ✅ Installation

KaraFan is **very easy** to install :

### 1️⃣ Choose a folder

... on your PC where you wish to store the « KaraFan » project and **Go inside it**.

### 2️⃣ Download the Install file

1. **Right-click** on the appropriate link for your system below
2. Choose « Save target link as ... »
3. Save it **in the folder you have chosen.**

### 💻 **[Windows ►► Install.bat](Data/Install.bat)**

> [!NOTE]
> If you have installed **Python 3.11** before WITHOUT using this Install.bat, you must **uninstall it** before !  
> Even those installed with the **Microsoft Store** !

> [!IMPORTANT]
> On Windows 11, you must **allow** first the execution of the file :
> 1. Right-click on the file
> 1. Choose « **Properties** »
> 1. In the « **General** » tab, click on the « **Unlock** » button
> 1. Click on the « **OK** » button

> [!WARNING]  
> You must execute it with **Administrator Rights** :
> 1. Right-click on the file
> 1. Choose to :  
> ![Run as Administrator](images/Run_as_Administrator.png)
> 1. Click on the « **Yes** » button

### 💻 **[Linux ►► Install.sh](Data/Install.sh)** --> untested !

> [!WARNING]
> You must change the file permissions and execute it with **Administrator Rights**.
> Execute the following commands in a terminal :
> ```bash
> chmod +x Install.sh
> sudo ./Install.sh
> ```

### 💻 **Mac OS X** --> ... *in progress* !

**DON'T CLICK** on the link above !

You **need to install** manually on your system :

- [**Python 3.11**](https://www.python.org/downloads/macos/) from the official website.
- Then, download [**Setup.py**](Data/Setup.py) from this wiki and **put it** in the folder you have chosen.
> [!NOTE]
> On Mac, all programs that use PyTorch (including KaraFan) will run on the **CPU** or **MPS** : it will be **slower** than with a Nvidia GPU.

----

Then ...

**RUN** this « **Install.xxx** » file by double-clicking on it.

**It will do all the dirty cheat for you !**

After the installation, there will be a new file in the folder you have chosen :

- **Setup.py** : for **First Install** and to **Update** the project when a new version is available.

### 3️⃣ Run « **Setup.py** » by double-clicking on it.

After the setup, there will be a new file in the folder you have chosen :

- **KaraFan.py** : to **Launch** the application.

### 4️⃣ Now, you can launch « **KaraFan.py** » by double-clicking on it.

**That's it, Enjoy !!** 😎

## ✅ How To Update ?

Are you deaf ?? 😜

I just told you !!

### ```Run the « Setup.py » file !```

What else ... ?

----

## 📂 STRUCTURE

After installation, you'll find new folders at the root of the folder you have chosen with the following structure :

| Folder | Function |
| ------ | -------- |
| / KaraFan | The main application |
| / KaraFan_user | Where config file & FFmpeg executable are saved |
| / KaraFan_user / Models | Where all the models are stored |
| / KaraFan_user / Multi_Song | If you want to test SDR with your own recipes |
| / Music | Here you can put your audio files (or choose another one) |
| / Results | Here you will find your extracted audio files (or another one) |

~

----
