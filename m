Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796694098;
	b=cIVwaEteKmJOGGc7h43miEaSd3miUXF79NQV2/p2FXLaBspZ5VeYnEFWhKOyEeilEgtn
	 iZDRPKWLdOyxPtkjNNAWe+i/yfobpm0w1KuL+SPwDL0TC1k40UnCsYuiLIhxj3VmWYHK1
	 SLb+x96ODAyEvKSDQL+A1St0V/eDrFQauyj4NuSEb/vmWkV9I9mu5I0cCmcQlCHFir5Ot
	 JlEB6y77RR327J47dDJfUuJDCZNiM4okxQZr+r/U8raot1TeoFbYvSbKaZcZL+iLXM8se
	 TnyU46WlYbqjH8ghx6/gJGtz2WCCk3/NEwJCVmLZjkEHA6IIuJA0xH+YHea3mZpdLwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796694098;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:To:Cc:Subject:Content-Language:
	 Organization:Content-Type:Content-Transfer-Encoding;
	bh=k5vSkxMkT9pM/diMzNbLFna18sWIwUQCdProlUXB3uo=;
	b=NMe3uAbEPTVhEQO/0WekrmP7l9123Kv8x62yCOKRcR35aqW55o+hVRx3xB4eSZ6ZrtAT
	 dskWxRkSe0thT8C8CnvNZ5ZVRHZ9BIXx6nkYlczlZjhreN0v8XS1Whd9MjPjpxGtNzrYh
	 oP/bojcJPXl8DNsVCUwzzWns+MXjX6itIJHWGzezIzr5c+87h0sxz7Axke7G3+r+9vBuU
	 ftkdgxYMToV9m6J10DGyP4qN0GWY/WO2N1hBPJYm7yv3XyeJF5wZUrp69RJhL3BaWIYd2
	 +2kvW9n1SRboPZIUIJfVC3XPx6Euao02nUfFVsE4gRRQbNx+FDhFXIigzROowdWLLig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=growthpath.com.au;
	spf=pass smtp.mailfrom=growthpath.com.au;
	dkim=pass header.d=growthpath.com.au header.i=@growthpath.com.au header.a=rsa-sha256 header.s=google header.b=VW7fHv9g;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67612606A32D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 01:41:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67612606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=growthpath.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=growthpath.com.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=growthpath.com.au header.i=@growthpath.com.au header.a=rsa-sha256 header.s=google header.b=VW7fHv9g
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cdece95eca4so1727598a12.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 17:41:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=growthpath.com.au; s=google; t=1796694098; x=1797298898; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:organization
         :content-language:subject:cc:to:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=k5vSkxMkT9pM/diMzNbLFna18sWIwUQCdProlUXB3uo=;
        b=VW7fHv9gUYwRRnhTMGKWvtDKZ3VZt8AQU64drM99cVN7gWC87diSjJafnYgj1F1qj9
         fDAiWDZURc90to3YJcOVjXpJgczrwylThdXhtNvehpHg9yTfyDHyiVxru4wjIJ4GTyEG
         oXWDZW7f6FYc+H4DqM2rXf41vTtQgzMd8ZW0A=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796694098; x=1797298898;
        h=content-transfer-encoding:content-type:organization
         :content-language:subject:cc:to:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k5vSkxMkT9pM/diMzNbLFna18sWIwUQCdProlUXB3uo=;
        b=xntAgydAnYYyrwgNIrz3f0j2OThhhI40DXzrv7Ru9PFT4zaVkaxT1TJegxx6slUzrr
         XbY3xzYvMQGNDg4sBG8EAKpp+BsoSaJhOsapCSbj0ZpB9XB1AiMXwUHCGsX1LFwxehGp
         BZDPTlRHPMOFOXtRG4N8b0gEaaJ+0ce1eRm8Sh0TvAVsquVyPr2yah543Gzc9t9OpE/j
         IWZJI3asRfDzbxAp1RK9qdhnvGzEUpzsl4G3XNyOmmK6MMWXQDIJST6xbrTS7MgDVQDJ
         f3L5oqH1FZLSuI/u7cJhiovWst/ozbn2/FZNOee9lj7+45kskT5CLnguDPFDvTT3Qwm7
         wusg==
X-Gm-Message-State: APuU4Z+Xu1ZfwiIJYt4Y8gUPkjNYONOO0Ref08PYJY8I+hUC5d0evSMN
	2HPgL2wuTxzw+2YixQk1Z4YvVx73VOSzX9bognc5ZU5t9dnsSc3iiHBAuJRNbXmJkO8=
X-Gm-Gg: AZFdTZeZ5/QpUMAJ1Ue1nBwRqS6byalGXzZu+IzjdLAppojezvIu1/tEuAZLY2eNYZU
	7b1RqRRLDhdlCPw+kxgi3KSpwvi/R8ck6u+mMf/l+xi9m01aH/JzPQ/fVsKI1hluuPvO8yd9jIZ
	XiCqr/f1qy1tQWhwW4Uz/TQOtT7dWRM9l55KjvTbDnRcR5eln1MsBn+p8RVsAHQYcF0j5OMdN43
	9O0iSly1qxRN+rS8PC49rPj+Vb8jkISTFzfgu6aSOUvSl2ERi2+DmcZi1xTtaen9gdF6F/gNtRq
	Eh3uSXH6/UvpflRHutbHeQk1Bu3+cmcKitZ5ZOy5g6T1b4DFj4z5R9OjeRoM2ac/JE2W78EX+k6
	9A6KwZZXPo5PbJl5TLRZgY8Xe7F4W2oCT53uZuFB6GR1gAiYEPP6CmXHoLS+HGD1GEYZIFod0+u
	Ncf2G83IxaSTm0H1oIqyospFFbnJGjeeiclKcwOha5Djai5qQwq/DQJ2bpKqQQvoJXTs+kYJXcT
	J13w2gLBrS+OMPvnSlLoh0JW64IU7S9WuJPJ8koaznPQrd7DpvEdHMMgicXdjmFz5wBZJqPTUqj
	whUXem+5B6m844VfMTu+fbsgw1/U8uevvq42fYVAveqkahRVY5alZUbPVbuRarEKjl+D9+bN+dH
	m7zw+pvQG1im151IsewPU/S3hHhVF9QzO/wAIdg87K5wpMIUcx7QifLrU+P63ts1J9C2SY2oX0p
	f+mEOyoySxvaqr
X-Received: by 2002:a05:6a20:734a:b0:3f9:b4c0:d3cd with SMTP id adf61e73a8af0-4156173ffd2mr10851706637.20.1796694097602;
        Mon, 07 Dec 2026 17:41:37 -0800 (PST)
Received: from ?IPV6:2403:5803:575a::1ea4? (2403-5803-575a--1ea4.ip6.aussiebb.net. [2403:5803:575a::1ea4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e00458ce9esm3965716b3a.56.2026.12.07.17.41.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 17:41:36 -0800 (PST)
Message-ID: <97d99927-5b54-431d-a670-ce4e8c413439@growthpath.com.au>
Date: Tue, 8 Dec 2026 12:41:32 +1100
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Tim Richardson <tim@growthpath.com.au>
To: sukhdeeps@marvell.com
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: atlantic: AQC113CS RX stalls with carrier up after global OOM (7.3.5)
Content-Language: en-US, en-AU
Organization: GrowthPath Pty Ltd
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On an AQC113CS, wired RX stopped around a global OOM on December 8.
Carrier stayed up and TX continued, but the host could no longer resolve
its gateway by ARP on br0. I expected RX to resume once memory was
available. It stayed stalled until I cycled the physical interface.

Observed once in normal use. No reliable reproducer or known-good kernel
under the same conditions. The affected kernel is 7.3.5; 7.3.8 is
installed for the next boot and has not been tested for this failure.

Setup:
   Ubuntu 26.10 x86_64, 7.3.5-070305-generic (Ubuntu mainline build)
   Kernel untainted at incident; in-tree atlantic, firmware 1.3.24
   PCI 0000:0c:00.0 [1d6a:94c0] rev 03, subsystem [1043:87f5]
   eno2 on bridge br0, 1000 Mb/s full duplex, 8 data RX queues,
   2048 RX descriptors per ring

The kernel logged a global OOM at 11:03:06 AEDT and killed a userspace
process at 11:03:08. No atlantic error, link transition, PCIe AER error
or NETDEV WATCHDOG timeout was logged before the manual reset in that
window. During the stall, with ARP requests going out via br0, the
25-second deltas from ethtool -S eno2 were:

   InPackets      +64       OutPackets      +63
   InPacketsDma    +0       InDroppedDma    +63

At 11:10 sysstat recorded 38,821,168 KiB of memory available. For the
next ten minutes eno2 still averaged 0.00 RX and 2.54 TX packets/s.
The gateway neighbor remained INCOMPLETE during the ARP test.

After "ip link set eno2 down && ip link set eno2 up", the kernel logged
link down at 11:22:04 and br0 forwarding again at 11:22:10. In the
post-reset five-second sample, InPacketsDma advanced by 232,
InDroppedDma was zero, and the gateway answered on br0.

One lead: queue 6 showed AllocFails=24, SkbAllocFails=0; both were zero
on the other data queues. These are cumulative: I have no pre-OOM
baseline. The logged page-allocation warning was in userspace swap-in,
not an atlantic stack. I did not capture IRQ, NAPI poll or ring-index
deltas while stalled.

In v7.3.5, aq_vec_poll() skips hw_ring_rx_fill() if aq_ring_rx_fill()
returns an error. What retries that refill if the queue has no more RX
completions? If it recurs, which pre-reset ring state would best
distinguish a refill failure from a hardware or firmware RX stall?

Meanwhile I will run a watchdog service to report and hopefully 
intervene is this happens again.

AI assistance: I used AI assistants to help collect and interpret host
diagnostics, check the kernel source and prior reports, and draft this
email. The counter deltas come from the live incident and recovery
samples; the OOM and reset times come from the host journal. The refill
explanation is a hypothesis from that review, not a reproduced cause.
-- 
*Tim Richardson BA, BSc, MAcc*

GrowthPath.

Bookings: https://www.vyte.in/growthpath

Mobile: +61 423 091 732 Office/Reception: +61 3 8678 1850.

Time zone is Melbourne, AU. Link for international time
planning:https://www.timeanddate.com/worldclock/meeting.html?p1=152
<https://www.timeanddate.com/worldclock/meeting.html?p1=152>

GrowthPath Pty Ltd ABN 18100392326

