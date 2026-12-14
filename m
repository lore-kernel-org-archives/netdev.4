Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242294;
	b=c71pwX1Lxmw1UX0upi0gWyxDoql/fT3ELOn9ehuSnY6KxX5q2jOC9dI9o2YhsnbXZ4Ru
	 XcKPYSBYDxGzpadh7G7mVOzl3r+Tdrkg/CUhvdFeFzheNk0WWpthXF7TIKnBn42IRtZUG
	 ZsPLlvo8kHWAS7u7nqBxxU9WRF+On3aSjVExKP8vITK24SY3uxM6+FtI8fUzOUVTlMqIz
	 ZCDz34xg+N0xtna/3Kyy7aZLMIF0WnFe5vJAMwTFtYTLdoQN/X0VyYSV4xzmQbNqY8flw
	 fEAvIeYmOy68PDAnUcRLPkMVz1vpZfan9KktSiSO4oopeyhcoEyb0ZDt/imZg7aQl6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242294;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=x+iaTjCIl1ChdZe3qGKoXgiZVu/bcbeIH5hV1ADzmNo=;
	b=VWBR0eAV3S2fHis6osbvrjK1/1yJ1J4UHWTU2jwUlce6ncors2NXME94Ouk1E69bwWdx
	 ATA/2x8HOO/9h9p+fYZ3RRM3gTTN27+gLlDlvP78WiPpEu6U5mwkl7JzPBESDGe/kWngo
	 doAXZfNv+Ssm6ClX2FdVfHEM37HQ2Vh2hs7pW+0WA1kyS6L+ai0X8h1tDOxEFfXsI3P4W
	 JWIGNflfJqmSVPo890nAR7wksHqT1I3SwqCn9LHXtqENum2q6i58PY2AFf3wQezeybnLt
	 n0Fqun9aiyMwNvZPXLiFfS5NmtNA3Gaounk2kNEWNMTXAGYzVsb2G67XiJGCQFg4DcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=FbS7HpP0;
	arc=none smtp.remote-ip=109.224.244.16
Received: from mail-24416.protonmail.ch (mail-24416.protonmail.ch [109.224.244.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D85BE606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 09:58:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D85BE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=FbS7HpP0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797242291; x=1797501491;
	bh=x+iaTjCIl1ChdZe3qGKoXgiZVu/bcbeIH5hV1ADzmNo=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=FbS7HpP0QkMT9JNp+CUWUMxvPdbjlSY97uIwQWUjjD6QQcI0kIgt1KhwynbCu2Pkm
	 Nc7JWIdtka1Nvdl3rT2jIarOIzjJHzRjIfhutlTNWt7uH5GxA+etLW4krlZoru1/zT
	 9sNfgx6o1VdaYCRxo7o+wMmjvDfOkvlO15gwb4jr6UxhzL/CIThTMutUMhSemPQvdY
	 IR+Nu/0OKGKqPQqruXBa/cy7TB1Yu/5yxlEg45t50mLOwLFcfUldj8aoKVBhHZIDR9
	 SY3z51q59rwYxnKS+V0QQABf1NgOtyVi5ksC+RTdL3id7VIxqt6m0PGAJ02LdgX/np
	 t3+Lbgkr2l0Eg==
Date: Mon, 14 Dec 2026 09:58:05 +0000
To: "hkallweit1@gmail.com" <hkallweit1@gmail.com>, "nic_swsd@realtek.com" <nic_swsd@realtek.com>
From: Filipe Dias <fsdias@protonmail.com>
Cc: "netdev@vger.kernel.org" <netdev@vger.kernel.org>, "andrew@lunn.ch" <andrew@lunn.ch>, "hau@realtek.com" <hau@realtek.com>
Subject: r8169: RTL8125D link Down/Up loop at 100Mbps on some boots
Message-ID: <08wZ6ZRuOr21S-7uBevgicXJjdeemH0aOYPCUQfhutWvjpCJtA1U1k5ztIR1v-kNN32mK_gwn65YDD1Pcz83zUmlxHL_8feJqSsDo9jeo20=@protonmail.com>
Feedback-ID: 27979526:user:proton
X-Pm-Message-ID: b894fea3d2bb538e872843b65102295740013d57
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable


Hi,

On some boots my onboard RTL8125D, driven by r8169, falls into a
link Down/Up loop at 100 Mbps and never comes out of it. Realtek's
out-of-tree r8125 driver on the same port doesn't do this. I posted
this first as a reply in the "RTL8125D breaks at 2.5Gbps" thread [1],
but the problem I see is at 100 Mbps, so I'm reporting it separately.

Hardware: ASUS ROG Strix SCAR 16 (G635LR), onboard
  RTL8125 [10ec:8125] rev 0c, subsystem 1043:208f
  r8169 identifies it as "RTL8125D, XID 688"
Kernel 7.2.15 (also seen on 7.2.8), linux-firmware 20260916
(Omarchy kernel package, which follows Arch's).

Symptom: on an affected boot the link goes Down/Up every ~5-7 s from
the moment the interface comes up, and it never recovers:

  r8169 0000:82:00.0 enp130s0: Link is Down
  r8169 0000:82:00.0 enp130s0: Link is Up - 100Mbps/Full - flow control rx/=
tx
  (repeats every ~6 s; 108 link-downs in 10 minutes, carrier_changes 208)

Traffic to the gateway mostly fails or is very slow (~300-400 ms RTT)
while this happens. ethtool -S during the loop showed tx_errors 30,
rx_errors 7, align_errors 7. The kernel log shows no PCIe/AER, reset
or firmware messages for the NIC, only the link messages.

Link partner: an office switch port that only advertises 10/100
(autoneg on, symmetric pause). We advertise 10/100/1000/2500.
master-slave cfg: preferred slave. EEE shows "enabled - inactive";
the partner advertises no EEE.

Once a boot is in this state, none of these steps stopped it:
  - advertising only 100baseT/Full (ethtool -s enp130s0 advertise 0x008)
  - unplugging and re-plugging the cable
  - modprobe -r r8169 && modprobe r8169 (the reload logged
    "rtl_rxtx_empty_cond =3D=3D 0 (loop: 42, delay: 100)" and
    "rtl_rxtx_empty_cond_2 =3D=3D 0 (loop: 42, delay: 100)")
  - warm reboot
  - full power-off (laptop shut down and unpowered)

It happens on some boots only: one boot earlier the same day, on the
same port, ran for ~30 minutes with a single link-down. Three 5-minute
load tests on this port were all clean: r8169 with rtl8125d-1.fw,
r8169 with the firmware file removed, and r8125. I haven't caught a
bad boot with the firmware file removed, so I can't say whether the
firmware plays a part.

Same cable, port and switch with r8125 9.018.00: no flapping
(carrier_changes 2 after boot, normal throughput), and I have used it
daily for weeks without a problem. Loading r8125 also ended the only
other episode on record, on 2026-10-26 (kernel 7.2.8, same port, ~130
Down/Up cycles in 15 minutes). On a 1 Gbps link at home I haven't
seen the problem with r8169.

Excerpt from a bad boot (r8169, kernel 7.2.15, MAC removed):

r8169 0000:82:00.0 eth0: RTL8125D, xx:xx:xx:xx:xx:xx, XID 688, IRQ 249
r8169 0000:82:00.0 eth0: jumbo features [frames: 16362 bytes, tx checksummi=
ng: ko]
r8169 0000:82:00.0 enp130s0: renamed from eth0
Realtek Internal NBASE-T PHY r8169-0-8200:00: attached PHY driver (mii_bus:=
phy_addr=3Dr8169-0-8200:00, irq=3DMAC)
[09:46:12] r8169 0000:82:00.0 enp130s0: Link is Down
[09:46:14] r8169 0000:82:00.0 enp130s0: Link is Up - 100Mbps/Full - flow co=
ntrol rx/tx
[09:46:18] r8169 0000:82:00.0 enp130s0: Link is Down
[09:46:20] r8169 0000:82:00.0 enp130s0: Link is Up - 100Mbps/Full - flow co=
ntrol rx/tx
[09:46:23] r8169 0000:82:00.0 enp130s0: Link is Down
[09:46:25] r8169 0000:82:00.0 enp130s0: Link is Up - 100Mbps/Full - flow co=
ntrol rx/tx
[09:46:30] r8169 0000:82:00.0 enp130s0: Link is Down
[09:46:32] r8169 0000:82:00.0 enp130s0: Link is Up - 100Mbps/Full - flow co=
ntrol rx/tx
... continues the same way, 108 link-downs by 09:57

The full kernel log of that boot is here:
https://gist.github.com/fsdias/e81a8740842d3f007d59852e19c13e08
I also have full ethtool, ethtool --show-eee, ethtool --show-pause
and ethtool -S output captured during the loop and can send any of it.

Final note: I'm not programmer and only got this far because I had Claude C=
ode to help me. Sorry if
I've missed something obvious. Happy to provide further information if nece=
ssary.

Thanks,

[1] https://lore.kernel.org/netdev/YK8uEFdmK6-3gCUdjS6WEY4tF2ObFjJplgs-faCQ=
OtxEOXkg8N4YyaTcguGHHHcDbNSkbZhr16dOeUIxYY2YJTUKjrH9aEnfA8ue6-1wx3A=3D@prot=
onmail.com/


