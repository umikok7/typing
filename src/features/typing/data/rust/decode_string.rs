impl Solution {
    pub fn decode_string(s: String) -> String {
        let (mut counts, mut prefixes, mut current, mut number) = (Vec::new(), Vec::new(), String::new(), 0usize);
        for ch in s.chars() {
            if ch.is_ascii_digit() { number = number*10 + ch.to_digit(10).unwrap() as usize; }
            else if ch == '[' { counts.push(number); prefixes.push(std::mem::take(&mut current)); number=0; }
            else if ch == ']' { let repeat=counts.pop().unwrap(); let prefix=prefixes.pop().unwrap(); current=prefix+&current.repeat(repeat); }
            else { current.push(ch); }
        }
        current
    }
}
