Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.77.101.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798550425;
	b=LTDF2FUeyaiiqyQFIJcR3YcNliY6zn+56zPyuowFiOwi50CXWNnR/oDlxr3uxqGZ+wPS
	 kT5Ac9yHqU8LXgrKeE9pPSMjCN+YcKuTMHm8DU/OvodWJXxMeBwvyJdrQFSt0NX1Y3UUC
	 qVCn2/YHEsUcZNWMjwJ9HzWs1YYV807duA969wXMyO8oigTEfY5HKAR1Ikt2KX0EkY5hv
	 CROVQ5xR3iN0VcO8tuYnU5wuDmlK2TrMBMRve8Iwv6R5uY7BPfKdHgnkkPLT8B+b5oKoE
	 m/t6Duqsqh0+o3p9VBZJRJuXYhxGHkg+/xudOp1RaPyL+Y3EGW0kiNiaUUPgtJgDNww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798550425;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-WP-MailID:
	 X-WP-AV:X-WP-SPAM;
	bh=nJRAcXw0dRuAgQkgO0mZ1DihApIGwpUUIfd6IApVkTo=;
	b=lXQctpIyjF1dD3CHesIQGoF9w4H/Hd7kzFK9/d/PKuM2qgaFd3ArmtBv8/i21o0+dd+I
	 9Gqyk1oidRKFdqjx5D+AaJ7DaWR18yVq7EzmDfBgdwIOOju6Ro9ncy7PRkuNRFxyuq5n8
	 7BCfVyfUiDvBjekL79CWp2n4e6a4h/GJ5VSTp9MVeJOKHRizEmyglmUtSGLyh7tcJnLkp
	 qUqncUZSruiIZRXw78GJpMXMdAuev8AA5pRXTSa3a7E3vpwaVCWOJ16OA+bnJNzAQuSCu
	 fJLs6G50Us95ahk/QNJm6ITObjnEfFCWhiV9N5dfW5nBlMK5YgK1J7S/FSr5xCvN7yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wp.pl;
	spf=pass smtp.mailfrom=wp.pl;
	dkim=pass header.d=wp.pl header.i=@wp.pl header.a=rsa-sha256 header.s=s20261130 header.b=Nfvkqd1q;
	arc=none smtp.remote-ip=212.77.101.11
Received: from mx4.wp.pl (mx4.wp.pl [212.77.101.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB119606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 13:20:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB119606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wp.pl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wp.pl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wp.pl header.i=@wp.pl header.a=rsa-sha256 header.s=s20261130 header.b=Nfvkqd1q
Received: (wp-smtpd smtp.wp.pl 26784 invoked from network); 29 Dec 2026 14:20:15 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=wp.pl; s=s20261130;
          t=1798550415; bh=nJRAcXw0dRuAgQkgO0mZ1DihApIGwpUUIfd6IApVkTo=;
          h=Subject:To:Cc:From;
          b=Nfvkqd1qOMdcykI0jsRcvSy27I9bjOsp1WsYNQ9EH7fRgVuspymqjwIM77PrCD9jD
           YV2dXDRkJ1+C2YRhg9/btcgmEmHZBEmJdW2mC2nELoAwl2xvDyGUQjuLzoeJaRwxVu
           QmGafJJErzv7HY6XzLj0jTtHNQSdZR/CCOxCPOlpjEwrbQzLAsJ6ERwhthe0ytHYmN
           wK40IXtYCNhjZx3YuUhnKrNHQ34mz1YqSMw5Ys/Q/LTzqGoj9xMzkS0F/PK+Iy3R1d
           gdSIsQsOaVSLsPMHLG1XlPCPGzw1mi2rgAf8SCNtCMOU/mDLfn4TLcJAJrw+lQJ6WM
           sNnlEpDpSkpDg==
Received: from [192.168.3.224] (83.5.234.122.ipv4.supernova.orange.pl [83.5.234.122])
          (envelope-sender <olek2@wp.pl>)
          by smtp.wp.pl (WP-SMTPD) with TLS_AES_256_GCM_SHA384 encrypted SMTP; 29 Dec 2026 14:20:15 +0100
Message-ID: <14ea384c-c407-4d7c-8566-a57546b374e2@wp.pl>
Date: Tue, 29 Dec 2026 14:20:14 +0100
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
Subject: Re: [PATCH net] net: dsa: qca8k: check for NULL phy in port_enable
To: netdev-bot+sinfo@kernel.org
Cc: ansuelsmth@gmail.com, andrew@lunn.ch, olteanv@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, xiaofeis@codeaurora.org, netdev@vger.kernel.org
References: <20261229124436.1389523-1-olek2@wp.pl>
 <179854858345.3287.12978290129843573171@kernel.org>
Content-Language: en-US
From: Aleksander Jan Bajkowski <olek2@wp.pl>
In-Reply-To: <179854858345.3287.12978290129843573171@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-WP-MailID: c8ef0619aab318e52a42215bf8de2ff1
X-WP-AV: skaner antywirusowy Poczty Wirtualnej Polski
X-WP-SPAM: NO 000000A [gSO0]                               

Hi,
I didn't realize that the issue was already fixed in the net tree.
Please withdraw this patch. The issue was observed on a Draytek 2132.
This device has an SFP cage connected to the QCA8337, and it triggers
a real panic.

Trace:
root@OpenWrt:~# ifconfig sfp up
[ 73.280000] CPU 0 Unable to handle kernel paging request at virtual 
address 00000234, epc == 8059f07c, ra == 822910c4
[ 73.290000] Oops[#1]:
[ 73.290000] CPU: 0 UID: 0 PID: 3348 Comm: ifconfig Tainted: G O 6.18.68 
#0 NONE
[ 73.290000] Tainted: [O]=OOT_MODULE
[ 73.290000] Hardware name: DrayTek Vigor 2132
[ 73.290000] $ 0 : 00000000 00000001 00000003 00000003
[ 73.290000] $ 4 : 00000244 00000234 00005242 81fb3b08
[ 73.290000] $ 8 : 00005243 00000060 0000a40f 000020a0
[ 73.290000] $12 : dffe0000 664fb52e b28d4000 00000001
[ 73.290000] $16 : 81e9e780 00000006 8228c080 82273000
[ 73.290000] $20 : 80a90000 81e0fe0c 81e0fe00 81ef8000
[ 73.290000] $24 : 5f002000 88749899
[ 73.350000] $28 : 8264e000 8264fc18 00000000 822910c4
[ 73.350000] Hi : 00000000
[ 73.350000] Lo : 375287fb
[ 73.350000] epc : 8059f07c phy_copy_pause_bits+0x0/0x48
[ 73.350000] ra : 822910c4 qca8k_port_enable+0xf0/0x10c [qca8k]
[ 73.350000] Status: 1100ff03 KERNEL EXL IE
[ 73.350000] Cause : 00800008 (ExcCode 02)
[ 73.350000] BadVA : 00000234
[ 73.350000] PrId : 00019556 (MIPS 34Kc)
[ 73.350000] Modules linked in: rt2800pci(O) rt2800mmio(O) rt2800lib(O) 
nft_flow_offload nft_fib_inet nf_flow_table_inet nf_flow_table 
ath10k_pci(O) ath10k_core(O) ath(O) rt2x00pci(O) rt2x00mmio(O) 
rt2x00lib(O) pppoe nft_rejecx
[ 73.450000] Process ifconfig (pid: 3348, threadinfo=cf3dae18, 
task=f84cce3a, tls=77e83e08)
[ 73.450000] Stack : 00018000 00000094 0000000c 0000000c 00000000 
00000000 00000000 82273000
[ 73.450000] 81f1c000 81ef8000 81f1c000 8082b404 00000000 81ef8000 
00000000 82273000
[ 73.450000] 00000000 808375d4 00000000 00000000 80b15320 80219ea8 
00000001 81ef8000
[ 73.500000] 00000000 80a2cda8 00000000 80620750 809da50c 8264fd10 
8264fe8c 00000000
[ 73.500000] 81c7b180 827dd3c0 81ef8000 00000000 81ef8000 00001043 
00000001 8062889c
[ 73.500000] ...
[ 73.500000] Call Trace:
[ 73.500000] [<8059f07c>] phy_copy_pause_bits+0x0/0x48
[ 73.500000] [<822910c4>] qca8k_port_enable+0xf0/0x10c [qca8k]
[ 73.500000] [<8082b404>] dsa_port_enable_rt+0x2c/0x7c
[ 73.500000] [<808375d4>] dsa_user_open+0x88/0xd4
[ 73.500000] [<80620750>] __dev_open+0xf0/0x210
[ 73.500000] [<8062889c>] __dev_change_flags+0x198/0x1f0
[ 73.550000] [<8062891c>] netif_change_flags+0x28/0x78
[ 73.550000] [<8062dc60>] dev_change_flags+0x48/0x8c
[ 73.550000] [<8072b390>] devinet_ioctl+0x2a4/0x89c
[ 73.550000] [<8072dfcc>] inet_ioctl+0x130/0x278
[ 73.550000] [<805ee060>] sock_ioctl+0x274/0x4a0
[ 73.550000] [<80270288>] sys_ioctl+0x4b0/0xa50
[ 73.550000] [<8002348c>] syscall_common+0x34/0x58
[ 73.550000]
[ 73.550000] Code: 8fb00010 03e00008 27bd0020 <8ca20000> 7c430380 
1060000d 8c820000 34424000 ac820000
[ 73.550000]
[ 73.590000] ---[ end trace 0000000000000000 ]---
[ 73.600000] Kernel panic - not syncing: Fatal exception
[ 73.600000] Rebooting in 3 seconds..

Best regards,
Aleksander


On 12/29/26 13:49, netdev-bot+sinfo@kernel.org wrote:
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>   - How the issue was discovered, e.g. hit in production, hit during
>     development, syzbot report, manual code inspection, LLM or static
>     analysis tool scan.
>
>   - Whether the issue was actually triggered, or is only theoretical
>     (e.g. found by LLM and not proven at runtime). If it was triggered
>     please include the symptoms, like the stack trace or kernel messages.
>
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
