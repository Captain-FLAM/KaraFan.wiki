Your **CONFIGURATION** will be saved each time you click the « **Start** » button and **when you close** the KaraFan application.

I've developed this project with **GUI** in mind and it works on your PC !

## ✅ Installation

KaraFan is **very easy** to install :

### 1️⃣ Choose a folder

... on your PC where you wish to store the « KaraFan » project and **Go inside it**.

### 2️⃣ Install Python

### 💻 Windows

Download :

- [**Install.exe**](Data/Install.exe) <-- The easiest way ! (auto-extract the BAT)
- [**Install.zip**](Data/Install.zip) <-- Bypass the Browser Security
- [**Install.bat**](Data/Install.bat) <-- Click to show, save it and rename to « **Install.bat** »

**It will do all the dirty cheat for you !**

Tested on VirusTotal : [Install.exe](https://www.virustotal.com/gui/file-analysis/YTBhYzIxNjU5ZDljMjZiNDEyMjJmY2VmZWQyOGIzMjY6MTcwMDEyODUwOQ==) , [Install.zip](https://www.virustotal.com/gui/file-analysis/OGY3MmFjODk4MDQ2MDg5OTFiNGQ2NzY1Zjg5ODAyNTc6MTcwMDEyODU1OA==) , [Install.bat](https://www.virustotal.com/gui/file-analysis/OTBkYmQ1YWU1ZjllMTllODJiOWY3NzJmNGIwNmJmNjQ6MTcwMDEyODY3MA==)

> [!NOTE]  
> If you have installed **Python 3.11** before **WITHOUT** using this Install.bat, you must **uninstall it** before !  
> Even those installed with the **Microsoft Store** !

> [!IMPORTANT]  
> On Windows 11, you must **allow first** the execution of the **BAT** file :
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

----

### 💻 Linux --> *untested !*

You have to install it **manually** on your system :

```bash
sudo apt install -y python3.11
```

> [!WARNING]  
> If you have an **AMD** GPU, you must install the ROCm driver : [**ROCm**](https://rocmdocs.amd.com/en/latest/Installation_Guide/Installation-Guide.html)  
> Then you have to install first **PyTorch** with the following command :
> ```bash
> pip3 install torch --index-url https://download.pytorch.org/whl/rocm5.6
> ```

### 💻 **Mac OS X** --> ... *in progress* !

You have to install it **manually** from the official website : [**Python 3.11**](https://www.python.org/downloads/macos/)

> [!WARNING]  
> If you don't have a GPU (**Silicon or AMD**), all programs that use PyTorch (including KaraFan) will run on the **CPU** : it will be **slower** than with a GPU.

> [!NOTE]  
> For more informations, [follow this link ...](https://docs.python.org/3.11/using/mac.html)

----

Then for **Linux** and **Mac OS X** :

1. **Right-click** on this link --> [**Setup.py**](Data/Setup.py)
2. Choose « Save target link as ... »
3. Save it **in the folder you have chosen.**

So ...

### 3️⃣ Run « **Setup.py** » by double-clicking on it.

After the install, there will be 3 new files in the folder you have chosen :

- **KaraFan.pyw** : to Launch the application in **pure GUI**.
- **Setup.py** : to **update** the application.
- **Install.bat** : <-- you can **remove** it, if you wish ...

### 4️⃣ Now, you can launch « **KaraFan.pyw** » by double-clicking on it.

**That's it, Enjoy !!** 😎

*(PLEASE : Report me Bugs in private message on Discord, or post a new issue on GitHub)*

## ✅ How To Update ?

Simply Run :

```
the « Setup.py » file !
```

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
