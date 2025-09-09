// 临时脚本：为常用单词创建简单的音频提示
// 这个脚本可以在浏览器控制台运行，生成基础的音频文件

const words = ['abandon', 'ability', 'above', 'about', 'accept'];

function createWordAudio(word) {
    const audioContext = new (window.AudioContext || window.webkitAudioContext)();
    
    // 创建简单的语音合成音效（模拟发音）
    const oscillator = audioContext.createOscillator();
    const gainNode = audioContext.createGain();
    
    oscillator.connect(gainNode);
    gainNode.connect(audioContext.destination);
    
    // 根据单词长度调整音调和持续时间
    const baseFreq = 300;
    const duration = Math.max(0.5, word.length * 0.1);
    
    oscillator.frequency.setValueAtTime(baseFreq, audioContext.currentTime);
    oscillator.frequency.exponentialRampToValueAtTime(baseFreq * 1.5, audioContext.currentTime + duration / 2);
    oscillator.frequency.exponentialRampToValueAtTime(baseFreq, audioContext.currentTime + duration);
    
    gainNode.gain.setValueAtTime(0.3, audioContext.currentTime);
    gainNode.gain.exponentialRampToValueAtTime(0.01, audioContext.currentTime + duration);
    
    oscillator.start(audioContext.currentTime);
    oscillator.stop(audioContext.currentTime + duration);
    
    console.log(`Generated audio for: ${word}`);
}

// 使用说明：在浏览器控制台中运行以下代码
// words.forEach(word => createWordAudio(word));

