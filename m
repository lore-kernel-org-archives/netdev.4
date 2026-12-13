Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.118.73.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797173572;
	b=0oshBGxAb8uQpPCtRBBdAOgkVNLKqPmMoU72PqwDhnkrX3mzeGYc58Lea1LztPBzAbtd
	 BdW7jnmM9L6Ocg0IX/Fjc9GIi6L2C6NictGO1BlGsyulVt3SJTLnUvkylHz8giPMoJPCl
	 6fAVjHIfgPnhsrcLa3VbMNNd5l0P5WdtVek1O+Wb4/1Rvw6U1hUCIOVbIBRDaI0LkCZJC
	 LroJdWBa8OyCD0022Q7YParSTpJZdyknbeelne8WeApS3gplFc3LMFkAilyyZ4zlTvv9Q
	 NCcHDilrmap4Tvmf29BaqRKf1R5VAPGwdT5Q4HhfYH/Zncc863TgjqxMr/PJgNhnnQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797173572;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:To:
	 Content-Language:From:Subject:Autocrypt:Organization:Content-Type:
	 Content-Transfer-Encoding;
	bh=NAlrBZTcxlkun5/geDnuZWBpzvrucyPfnBUChkswoss=;
	b=wvKyz+6q3U1AeMq7Shuk4j96jRR8CLSzk/uEz0nx9s5ZzCcBxJa4/F0BJEo1w/mWzQI3
	 kOPOX4OULYbTrj4hFH5mwTjIcyyTeIze2HQa8xQLpJImOFfx0bN6WnzrQr79mJKO+SYfv
	 SJqzHLYgAEvF4tQM8DvAidmPTXFuQZekVTfew4/BaxcnE4QS7g2X5Ip+QcnD6gZ0PS9Fi
	 YE/ILKio2ztrOaowYFlDt3aW4ty+7/hnVv7caOcCG9jxeHJSWHafP91117VT8/bDrZaut
	 /RJsmw6nBanj/+9AFvzRHVKtlW/gxDBTSi7ku/5ljPsmSRh/Kz8Z/ITr10dUqDNJUeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=thelounge.net;
	spf=pass smtp.mailfrom=thelounge.net;
	arc=none smtp.remote-ip=91.118.73.15
Received: from mail.thelounge.net (mail.thelounge.net [91.118.73.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD5D6606A31D
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 14:52:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD5D6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=thelounge.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=thelounge.net
Received: from [10.10.10.2] (rh.vpn.thelounge.net [10.10.10.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: h.reindl@thelounge.net)
	by mail.thelounge.net (THELOUNGE MTA) with ESMTPSA id 4jnR9k2WnfzXlJ
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 15:52:21 +0100 (CET)
Message-ID: <36ffe955-310e-4fd2-91d4-eb3ca3d407d8@thelounge.net>
Date: Sun, 13 Dec 2026 15:52:37 +0100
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
To: netdev@vger.kernel.org
Content-Language: en-US
From: Reindl Harald <h.reindl@thelounge.net>
Subject: RTNL: assertion failed at ./include/net/netdev_lock.h
Autocrypt: addr=h.reindl@thelounge.net; keydata=
 xsDNBFq9ahEBDADEQKxJxY4WUy7Ukg6JbzwAUI+VQYpnRuFKLIvcU+2x8zzf8cLaPUiNhJKN
 3fD8fhCc2+nEcSVwLDMoVZfsg3BKM/uE/d2XNb3K4s13g3ggSYW9PCeOrbcRwuIvK5gsUqbj
 vXSAOcrR7gz/zD6wTYSNnaj+VO4gsoeCzBkjy9RQlHBfW+bkW3coDCK7DocqmSRTNRYrkZNR
 P1HJBUvK3YOSawbeEa8+l7EbHiW+sdlc79qi8dkHavn/OqiNJQErQQaS9FGR7pA5SvMvG5Wq
 22I8Ny00RPhUOMbcNTOIGUY/ZP8KPm5mPfa9TxrJXavpGL2S1DE/q5t4iJb4GfsEMVCNCw9E
 6TaW7x6t1885YF/IZITaOzrROfxapsi/as+aXrJDuUq09yBCimg19mXurnjiYlJmI6B0x7S9
 wjCGP+aZqhqW9ghirM82U/CVeBQx7afi29y6bogjl6eBP7Z3ZNmwRBC3H23FcoloJMXokUm3
 p2DiTcs2XViKlks6Co/TqFEAEQEAAc0mUmVpbmRsIEhhcmFsZCA8aC5yZWluZGxAdGhlbG91
 bmdlLm5ldD7CwREEEwEIADsCGyMFCwkIBwIGFQoJCAsCBBYCAwECHgECF4AWIQSdK0bNvBQK
 NnU65NczF01aWJK3uAUCWr1qowIZAQAKCRAzF01aWJK3uEznDACGncwi0KfKOltOBmzIQNIn
 7kPOBFU8KGIjONpg/5r82zwDEpFOTKw+hCttokV6+9K+j8Iut0u9o7iSQNA70cXqkaqPndxB
 uRIi/L6nm2ZlUMvQj9QD5U+mdTtSQH5WrC5lo2RYT2sTWoAFQ6CSnxxJd9Ud7rjbDy7GRnwv
 IRMfFJZtTf6HAKj8dZecwnBaHqgZQgRAhdsUtH8ejDsWlfxW1Qp3+Vq008OE3XXOFQX5qXWK
 MESOnTtGMq1mU/Pesmyp0+z58l6HyUmcoWruyAmjX7yGQPOT5APg2LFpMHA6LIu40mbb/pfg
 5am8LWLBXQRCP1D/XLOuQ5DO6mWY0rtQ8ztZ5Wihi5qA9QKcJxmZcdmurlaxi3mavR3VgCIc
 3hDPcvUqBwB5boNZspowYoHQ21g9qyFHOyeS69SNYhsHPCTr6+mSyn+p4ou4JTKiDRR16q5X
 hHfXO9Ao9zvVVhuw+P4YySmTRRlgJtcneniH8CBbr9PsjzhVcX2RkOCC+ObOwM0EWr1qEQEM
 ANIkbSUr1zk5kE8aXQgt4NFRfkngeDLrvxEgaiTZp93oSkd7mYDVBE3bA4g4tng2WPQL+vnb
 371eaROa+C7/6CNYJorBx79l+J5qZGXiW56btJEIER0R5yuxIZ9CH+qyO1X47z8chbHHuWrZ
 bTyq4eDrF7dTnEKIHFH9wF15yfKuiSuUg4I2Gdk9eg4vv9Eyy/RypBPDrjoQmfsKJjKN81Hy
 AP6hP9hXL4Wd68VBFBpFCb+5diP+CKo+3xSZr4YUNr3AKFt/19j2jJ8LWqt0Gyf87rUIzAN8
 TgLKITW8kH8J1hiy/ofOyMH1AgBJNky1YHPZU3z1FWgqeTCwlCiPd6cQfuTXrIFP1dHciLpj
 8haE7f2d4mIHPEFcUXTL0R6J1G++7/EDxDArUJ9oUYygVLQ0/LnCPWMwh7xst8ER994l9li3
 PA9k9zZ3OYmcmB7iqIB+R7Z8gLbqjS+JMeyqKuWzU5tvV9H3LbOw86r2IRJp3J7XxaXigJJY
 7HoOBA8NwQARAQABwsD2BBgBCAAgFiEEnStGzbwUCjZ1OuTXMxdNWliSt7gFAlq9ahECGwwA
 CgkQMxdNWliSt7hVMwwAmzm7mHYGuChRV3hbI3fjzH+S6+QtiAH0uPrApvTozu8u72pcuvJW
 J4qyK5V/0gsFS8pwdC9dfF8FGMDbHprs6wK0rMqaDawAL8xWKvmyi6ZLsjVScA6aM307CEVr
 v5FJiibO+te+FkzaO9+axEjloSQ9DbJHbE3Sh7tLhpBmDQVBCzfSV7zQtsy9L3mDKJf7rW+z
 hqO9JA885DHHsVPPhA9mNgfRvzQJn/3fFFzqmRVf7mgBV8Wn8aepEUGAd2HzVAb3f1+TS04P
 +RI8qKoqeVdZlbwJD59XUDJrnetQrBEfhEd8naW8mHyEWHVJZnSTUIfPz2sneW1Zu2XkfqwV
 eW+IyDAcYyTXqnEGdFSEgwgzliPJDWm5CHbsU++7Kzar5d5flRgGbtcxqkpl8j0N0BUlN4fA
 cTqn2HJNlhMSV0ZocQ0888Zaq2S5totXr7yuiDzwrp70m9bJY+VPDjaUtWruf2Yiez3EAhtU
 K4rYsjPimkSIVdrNM//wVKdCTbO+
Organization: the lounge interactive design
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

eveyrtime i turn on my TV which is connected to a 4port NIC runnign as 
bridge the same kernel errors

[Sat Dec 12 17:57:11 2026] RTNL: assertion failed at 
./include/net/netdev_lock.h (72)
[Sat Dec 12 17:57:11 2026] WARNING: ./include/net/netdev_lock.h:72 at 
netif_queue_set_napi+0xe0/0x110, CPU#2: kworker/u48:5/76872
[Sat Dec 12 17:57:11 2026] Modules linked in: sch_hfsc wireguard 
libcurve25519 ip6_udp_tunnel udp_tunnel bridge stp llc nft_chain_nat 
xt_MASQUERADE nf_nat nft_log nft_limit xt_connlimit nf_conncount 
xt_recent xt_NFLOG nfnetlink_log ipt_REJECT nf_reject_ipv4 xt_limit 
xt_iprange xt_multiport xt_set xt_tcpmss xt_TCPMSS xt_conntrack 
nf_conntrack nf_defrag_ipv6 nf_defrag_ipv4 nft_compat nf_tables 
ip_set_hash_net ip_set_bitmap_port ip_set vmw_vmci vmmon(OE) vmnet(OE) 
vfat fat xe drm_gpusvm_helper gpu_sched drm_gpuvm drm_ttm_helper 
drm_exec drm_suballoc_helper iwlmvm i915 mac80211 intel_rapl_msr 
intel_rapl_common intel_uncore_frequency intel_uncore_frequency_common 
intel_pmc_core pmt_telemetry pmt_discovery pmt_class 
intel_pmc_ssram_telemetry intel_pmc_pwrm_telemetry intel_vsec libarc4 
snd_usb_audio iwlwifi nvme x86_pkg_temp_thermal snd_usbmidi_lib 
intel_powerclamp drm_buddy snd_hwdep ttm spi_nor mc spd5118 snd_ump 
iTCO_wdt regmap_i3c igb mei_wdt mtd snd_rawmidi r8169 nvme_core mei_pxp 
drm_display_helper coretemp i3c intel_pmc_bxt mei_hdcp
[Sat Dec 12 17:57:11 2026]  wmi_bmof rapl cfg80211 snd_seq cec 
intel_cstate realtek snd_seq_device i2c_i801 spi_intel_pci nvme_keyring 
i2c_algo_bit e1000e intel_uncore nvme_auth dca spi_intel video snd_pcm 
i2c_smbus idma64 phy_package mei_me uas snd_timer mei snd acpi_pad 
acpi_tad wmi usb_storage rfkill soundcore fuse raid1 spi_pxa2xx_platform 
dw_dmac spi_pxa2xx_core serio_raw intel_oc_wdt binfmt_misc i2c_dev
[Sat Dec 12 17:57:11 2026] CPU: 2 UID: 0 PID: 76872 Comm: kworker/u48:5 
Tainted: G        W  OE       7.3.8-200.fc44.x86_64 #1 PREEMPT(full)
[Sat Dec 12 17:57:11 2026] Tainted: [W]=WARN, [O]=OOT_MODULE, 
[E]=UNSIGNED_MODULE
[Sat Dec 12 17:57:11 2026] Hardware name: HP HP Elite Tower 600 G9 
Desktop PC/8950, BIOS U01 Ver. 02.05.01 09/02/2022
[Sat Dec 12 17:57:11 2026] Workqueue: pm pm_runtime_work
[Sat Dec 12 17:57:11 2026] RIP: 0010:netif_queue_set_napi+0xec/0x110
[Sat Dec 12 17:57:11 2026] Code: 24 8b 4c 24 08 85 c0 44 8b 4c 24 0c 4c 
8b 54 24 10 0f 85 59 ff ff ff 48 8d 3d b0 8f df 01 ba 48 00 00 00 48 c7 
c6 61 ce 87 a8 <67> 48 0f b9 3a 4c 8b 54 24 10 44 8b 4c 24 0c 8b 4c 24 
08 4c 8b 04
[Sat Dec 12 17:57:11 2026] RSP: 0018:ffffd1b048fcbcb8 EFLAGS: 00010246
[Sat Dec 12 17:57:11 2026] RAX: 0000000000000000 RBX: ffff8eda09440b00 
RCX: 0000000000000000
[Sat Dec 12 17:57:11 2026] RDX: 0000000000000048 RSI: ffffffffa887ce61 
RDI: ffffffffa96e55f0
[Sat Dec 12 17:57:11 2026] RBP: ffff8eda09440000 R08: ffff8eda09440000 
R09: 0000000000000000
[Sat Dec 12 17:57:11 2026] R10: ffff8eda203b0850 R11: 0000000000000000 
R12: 0000000000000000
[Sat Dec 12 17:57:11 2026] R13: 0000000000000001 R14: ffff8eda01565000 
R15: 0000000000000001
[Sat Dec 12 17:57:11 2026] FS:  0000000000000000(0000) 
GS:ffff8ee995141000(0000) knlGS:0000000000000000
[Sat Dec 12 17:57:11 2026] CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
[Sat Dec 12 17:57:11 2026] CR2: 0000267a98303008 CR3: 000000023c42c001 
CR4: 0000000000f70ef0
[Sat Dec 12 17:57:11 2026] PKRU: 55555554
[Sat Dec 12 17:57:11 2026] Call Trace:
[Sat Dec 12 17:57:11 2026]  <TASK>
[Sat Dec 12 17:57:11 2026]  igb_set_queue_napi+0x4d/0xc0 [igb]
[Sat Dec 12 17:57:11 2026]  __igb_open+0x3bc/0x680 [igb]
[Sat Dec 12 17:57:11 2026]  ? delay_halt.part.0+0x36/0x60
[Sat Dec 12 17:57:11 2026]  __igb_resume+0x151/0x240 [igb]
[Sat Dec 12 17:57:11 2026]  ? __pfx_pci_pm_runtime_resume+0x10/0x10
[Sat Dec 12 17:57:11 2026]  ? rpm_resume+0x1b4/0x750
[Sat Dec 12 17:57:11 2026]  ? __pfx_pci_pm_runtime_resume+0x10/0x10
[Sat Dec 12 17:57:11 2026]  ? __pfx_pci_pm_runtime_resume+0x10/0x10
[Sat Dec 12 17:57:11 2026]  __rpm_callback+0x56/0x1e0
[Sat Dec 12 17:57:11 2026]  ? __pfx_pci_pm_runtime_resume+0x10/0x10
[Sat Dec 12 17:57:11 2026]  rpm_callback+0x30/0x80
[Sat Dec 12 17:57:11 2026]  rpm_resume+0x50f/0x750
[Sat Dec 12 17:57:11 2026]  ? psi_task_switch+0x1fa/0x3b0
[Sat Dec 12 17:57:11 2026]  ? finish_task_switch.isra.0+0xc3/0x3e0
[Sat Dec 12 17:57:11 2026]  pm_runtime_work+0x70/0xb0
[Sat Dec 12 17:57:11 2026]  process_one_work+0x1d6/0x3d0
[Sat Dec 12 17:57:11 2026]  worker_thread+0x1a6/0x310
[Sat Dec 12 17:57:11 2026]  ? __pfx_worker_thread+0x10/0x10
[Sat Dec 12 17:57:11 2026]  kthread+0xe6/0x120
[Sat Dec 12 17:57:11 2026]  ? __pfx_kthread+0x10/0x10
[Sat Dec 12 17:57:11 2026]  ret_from_fork+0x1a3/0x270
[Sat Dec 12 17:57:11 2026]  ? __pfx_kthread+0x10/0x10
[Sat Dec 12 17:57:11 2026]  ret_from_fork_asm+0x1a/0x30
[Sat Dec 12 17:57:11 2026]  </TASK>
[Sat Dec 12 17:57:11 2026] ---[ end trace 0000000000000000 ]---
[Sat Dec 12 17:57:13 2026] igb 0000:07:00.3 lan-tv: igb: lan-tv NIC Link 
is Up 100 Mbps Full Duplex, Flow Control: RX/TX
[Sat Dec 12 17:57:13 2026] br-lan: port 1(lan-tv) entered blocking state
[Sat Dec 12 17:57:13 2026] br-lan: port 1(lan-tv) entered forwarding state
