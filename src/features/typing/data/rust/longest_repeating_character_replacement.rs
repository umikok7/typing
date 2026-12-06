impl Solution {
    pub fn character_replacement(s: String, k: i32) -> i32 {
        let bytes=s.as_bytes(); let mut counts=[0usize;26]; let (mut left,mut max_freq,mut best)=(0,0,0);
        for right in 0..bytes.len() { let idx=(bytes[right]-b'A') as usize; counts[idx]+=1; max_freq=max_freq.max(counts[idx]);
            while right-left+1-max_freq>k as usize { counts[(bytes[left]-b'A') as usize]-=1; left+=1; }
            best=best.max(right-left+1);
        }
        best as i32
    }
}
