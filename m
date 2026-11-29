Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795976458;
	b=Y7IFaPO20zky0qBteCj4hiD1ptUyjeL2Efee04MM9vnBqaJ9r3N0652ivl3QCUp196oc
	 lzYJMRuweYKcYDhgffO7vth0AoA6bhXXigbELeP+afZ0S0QNJXBpuw6L0rp6h8O3YiBbh
	 UDY1tyk/mis0B5ok+J7TtfX75/BAAPAUccYRDGiT8L3WPM622Ki99r+JtYrHKtosHlVBj
	 R/2EjUh+HP6xJthdUgm4EQYxEOjpk735eqTBxpup49H+qc9uzUjB9rr73nMxmG7OyiyTm
	 8rCrKVA7slwXlCcPuyl/pGGsSw/+Rnk+yQOgd5j+p+snCDqD9X/ZNdCul1Y3jeIbQmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795976458;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ey6WDhB9DEB5PjfCYZymmZ4Mz+10mJ5tUuw/+28BnKU=;
	b=Bc3jfb7oPTRNmBrOwcJNoeGwkfjid+248N0Yk642uKcgMfs8xT7JvtWAdWAX6m2VoS3U
	 oR9zMCZpZz2sFpeUpeHeegzwF6rjq402cG57VTTio4Rhf4WsW2PGab92sISIZ4nHYi13j
	 7B2ud5Gxw+0wEoXYsQt/yBIhhZf+R7UubUhk2ayjTMMjmtEAwt3PWjDN5cSJICADSUMwz
	 +3J6+GdBEx4AAwZ1KS6/u69+DYoQpI2v9yUFm2s3vhhOraEhvXUPga0JQOfwWcl5NWrbo
	 Py0lICxtcol2sg+NNCseAtDYrPXXUNLvim901Pq7Q+hyMpNn28ptekb9YNe0lXrx1Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dsaunders.org;
	spf=pass smtp.mailfrom=dsaunders.org;
	dkim=pass header.d=dsaunders.org header.i=@dsaunders.org header.a=rsa-sha256 header.s=protonmail2 header.b=FxO04BCT;
	arc=none smtp.remote-ip=185.70.43.97
Received: from mail-4397.protonmail.ch (mail-4397.protonmail.ch [185.70.43.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB50C606A31C
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 18:20:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB50C606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=dsaunders.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dsaunders.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dsaunders.org header.i=@dsaunders.org header.a=rsa-sha256 header.s=protonmail2 header.b=FxO04BCT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dsaunders.org;
	s=protonmail2; t=1795976454; x=1796235654;
	bh=ey6WDhB9DEB5PjfCYZymmZ4Mz+10mJ5tUuw/+28BnKU=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=FxO04BCTsDGqtX5ACeJDTW64Up/7pU5n1+RRgwglx8UHUi9B4DY/bOUrr9ltcqX1o
	 kTEmyH/6OxBKDk2qYELmCZJUk8aaeH1513c6VHmBJByyjyrgucP+fk9V0EYJcxpWNy
	 4OBhVUN4fQkzUTaH8GOmsf7jHgdnU5Je9OSHsWSzwzVnNJmVMSawmCuoMYS2vIKw0K
	 AOqRYa+ZiTAelGZJVP3V9YhemCdh0dSnVzsV8ec6bDUhXWeIgNAlQjLPryTTgPacHc
	 zRG+CnK8Ws8lYTDw0qxqR6dGCpQE0M5G3xsi2FIklQ4AY2bEj6sbtPZnKZi2Bpv/uK
	 50FCTAukepSPg==
Date: Sun, 29 Nov 2026 18:20:51 +0000
To: "hi@lbrg.dk" <hi@lbrg.dk>
From: David Saunders <dave@dsaunders.org>
Cc: "sukhdeeps@marvell.com" <sukhdeeps@marvell.com>, "netdev@vger.kernel.org" <netdev@vger.kernel.org>
Subject: Re: [BUG] atlantic: AQC113 napi_disable() hangs in aq_nic_stop() after resume from S3, wedging rtnl
Message-ID: <9IEhTck-A1n97lE1DbvRK0mGrSEIN3xw6A3iHXOnB2QX4qZAT8z9OIScq_K2JQcH_i7oAGJGVxI5qv3DC_k9wKm2OV47ftftfbGoLAfp1DU=@dsaunders.org>
Feedback-ID: 36432449:user:proton
X-Pm-Message-ID: 4e7f5f6ac06599f63bf9f7fd63447869d1ba6983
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

Hi Jonas, all,

Another data point for this, on different hardware: the AQC113 built
into a CalDigit TS5 Plus Thunderbolt 5 dock, with s2idle instead of S3.

  Host:   Dell XPS 14 DA14260 (Panther Lake), BIOS 1.13.0, s2idle only
  Kernel: 7.3.6-300.fc45.x86_64 (Fedora 45)
  NIC:    AQC113 in a CalDigit TS5 Plus (JHL9480), dock NVM 64.01 at
          the time; "atlantic: Detect ATL2FW 1050027"; 2500 Mb/s link
  Setup:  enp5s0 managed by NetworkManager, default route; no bond

Reproduced with 30 s RTC-wake s2idle cycles. Cycle 8 resumed with:

  pcieport 0000:03:01.0: Data Link Layer Link Active not set in 100 msec
  atlantic: Boot code hanged
  atlantic 0000:05:00.0: PM: dpm_run_callback(): pci_pm_resume returns -110
  atlantic 0000:05:00.0: PM: failed to resume async: error -110

(03:01.0 is the dock's downstream port above the NIC.) The system came
back, but from then on NetworkManager logged nothing at all (normally
~20 lines per wake), Wi-Fi never reconnected and network clients timed
out, which looks like rtnl being held. 30 minutes later the dock was
unplugged (pciehp link down on the root port, no atlantic messages at
all on removal), then the next suspend:

  systemd-logind: Delay lock is active (UID 0/root, PID 1406/NetworkManager=
) but inhibitor timeout is reached.
  systemd-sleep: Failed to freeze unit 'user.slice': Connection timed out
  PM: suspend entry (s2idle)
  Filesystems sync: 0.012 seconds

and nothing more from the kernel ("Freezing user space processes" never
printed), although logind still logged lid and power-key events 15
minutes later. Hard reset needed. This kernel has no hung task detector, so=
 I
have no stack, but the sequence matches yours, and here the trigger is
a resume that fails with -110 because the NIC's PCIe link isn't back.

The link-training failure itself recurs occasionally (2 of 29 cycles,
also after updating the dock to NVM 71.1). With atlantic unloaded
before suspend and reloaded after resume it is harmless: the NIC is
just absent until the dock is re-authorized through thunderbolt sysfs,
which brings it back cleanly. With that workaround: 17/17 cycles clean,
including a long sleep. So the PCIe/Thunderbolt side provides the
trigger, but what makes it fatal is the driver leaving the netdev in a
state where the next close hangs after a failed resume.

Happy to test patches on this hardware.

Thanks,
David Saunders

