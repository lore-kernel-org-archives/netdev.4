Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797431059;
	b=3iuQVM/iyAr4Dt+nqVGlEiNf20viGfYxyD5fbjCHf4B6R2t91q8VwH0JNSa/Wa7I0g02
	 aVW9lItqjYVjxa8e3aE/uJPvOZ4EWG4eB/EMRCSLkXV85akrejrbliOFWWvLFQraP3Vca
	 kmJOeotGV0xv/5iLp6KR5DD1nwu5mxI3AJY36vQNb3nj+h4UKvMDB325da1NLdSfrXIZ+
	 indieioA3fjJP2ge1y9I6tjwvufl/2anD3vQSEFoquuvt5YG+JpsB37iXhAdZiA4qlnLv
	 EG0ha9aFWb+TatoZPPw0Uq/0PySirKW5rxh4NM3sFMLAiUehjdNYlY43p24U4ZhpLtw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=kc6IaHkRBw7m176zNopg7255uAWk32oinRdFMPANTn0=;
	b=cTF/EJgwoMAWur8IWKkUvptGqZ46uTj2ryFWzSjtwTYl5HBk+HkVrJrigYqxsIy5OWxY
	 v5VI/ep3YyNd1QarOVw4tGWyT5J/lRWFXLVVDZJLPiNOGgvsLUJFEm8JIZ40sk2z4De7c
	 2qf2V/JXZ/RvewzbaTzf3nOd99TzK3AY9bwv74VaiLlmH5Kp5v/Ebuhyxgwm7iff2QpjW
	 IWHi4qoZmPV2Se6AV81YYZkWArr0uI7ImbWJP1l/sH1xM8Z3pEe0x6sSq6FydBLrnDSvU
	 r27UEoLLfSGLPOQ0jZPec07UreiLy0OR9jaMIzgIfURB407wR0Z1SrIuqvjPGudu84g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ANOPG4Cb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9E49606A321
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 14:24:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9E49606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ANOPG4Cb
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-9243f3dfa76so3174356d6.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 06:24:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797431058; cv=none;
        d=google.com; s=arc-20260327;
        b=jIOJkVTBJX53MMRvQBpLSNNpHiV0A1tWuCDgvAh9eRWn0jGyo7Qb5ymVhc0+6zwg53
         4P4fcrGoOze4HsULx8iYaN06FsIq6Nbjd5yt7kSYPkek4773J2+Xo0fl3db/qokkZB5P
         1Ag34njzbDPYkLiiFpnzPoLFzCpYZdoExqDmLtonIc91Eg82Fj5GheRYVldgWo51SKch
         fNHCBVgBZa1pZRhpIL+fNjnDkPBqxCr1BTHKic0cRDiB/8lSiWrdTO6wEr/0QvNOevDl
         sRFuW7nRt/fbs+rL+DDX1xv/qV3/969yYo1WhzT2jlKxiYWtweRrAF0eZFS4zr5VPZeq
         m/sQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=kc6IaHkRBw7m176zNopg7255uAWk32oinRdFMPANTn0=;
        fh=p90gdEEJ2jWIDqu36z626/gceidZBEC4MlWGKA7ukHw=;
        b=aTu/EAtaOrbTzdoq7vBjBobAxB45uss7S2o4r/waDBBPQi7SlOwflaYjtS3hPgDGfr
         rGbbvoNLNsAyaDpVvHJXmRxQtqfM3KUDVMISiYSYAaZrXJTZlvdBoWFOHWwcJ+825U+R
         Orrhh9gdOYmypk3JWFD92nRBtKdmJM/qsGVHmoVFqLH6NMlNbNEGrUHZVSmSzB0uJnAm
         n54XFJn74UopCK2/kEVxf1j0kyEIxYuHhWDSwrgmpITbsrk+9WXhcF5dQB1hUuGK/1bm
         bhGEZCpP36iMiGzylrViXlp1HUnIR6jC3RgT2/rzMfdHkHF/EINLxxcjnkdUx0s0FgFI
         +CYQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797431058; x=1798035858; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kc6IaHkRBw7m176zNopg7255uAWk32oinRdFMPANTn0=;
        b=ANOPG4CbS29DXsV/kpHl2JXH+fsYpPH16/OqxphdOcM4X6I6h56WQ9jGJyGHetsvIj
         7usJ5Y+WusGMnKIsUVASagBtdCnS6eHKourJvz2jYyE/VPOBaUy8Okm9c+zeFwMGC94Q
         2zUiys2md3sgRhdQooNH/D2EWZFBM1KjFnVEgbirxQfbqS7krYpp3k2E+8dnYNIxzNeZ
         jEndCaP02UVKrQoufSz8ssfw5vOXwKGBurt/l82fWj2pd22RiLc8BOVlHA+mX/x4C7+A
         cV93/+AqQ3EGa6TbUCihqxeQCG4EScRs88krmV666LcRPWfWY3KX0XMDxY7260ZiDI79
         CXXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797431058; x=1798035858;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kc6IaHkRBw7m176zNopg7255uAWk32oinRdFMPANTn0=;
        b=XxP/6xnDiJ4MPEOyvI1rfsmqZ2o2kgWOIK2G39B51bmam/5/+d9tDgAetfTA3yy7yb
         DdRiTKGusO4SZcg0fnP01ylMk+B+JhkOMWtgozYi8P0EHGvsrgXhCcw1djdrT7NJkq8L
         LsdVcdl025zqtbiL9S58d6VgytvQSLl7nkawMVgz1CaEc4hm40W/WSdK6/wwEMN1g11o
         ofD0KGcPo8JgJvJ7UwGTIKlefxeIIn+dYXPznciJikIZ5vyjCgYm3ziueNnh2jC5/HC0
         iPZQFAFOYf38tELXeJ8aMMgVsIBgwD4g48dt2D8Sh5XTMhH56YG81MQRlR3wBRikyGLv
         bZlA==
X-Forwarded-Encrypted: i=1; AL+hErFevI9QsdqYAyZvghkq+FVZMoudutpxA7NuI6cF7zJ2n1tspMXquVEEejXLxIyv0mxu0gSSxVY=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2SdSdWdlOvrGGviDkoRyKmQkCDaq5oomFQ9gpy1oWEuH3sZDP
	y+s1Vp9b/fspK1LBATGJrusL/deS9twSHcn6Oa/1w/45POK0L2YH33aAL4VIxbHPGa8Jl3swP+D
	3lOtikwWWrQXhRamD4JL7dvPnFuOPJyw=
X-Gm-Gg: AZFdTZenwCRW2b4P+p7snmANFZ3l31J2RazmgpmpeEIZirnj1s3nFQHhZuR/YvbxrfE
	NqdDmL3qcyS0jReI5R5IwJza5isB9Std4n35gOggWjn+37JgNCKMA7xNPyV2ljrSXd6qq8bVtQY
	nV5e6211EbP4NGFlGbFXeCE8Vni/vhreG8kV+oR8EeeWPt/nDU7KpahOQvUZVX73yWH73DqoW78
	xCShrlNuKWXCFeWpohi8pSwZJl+OSdfwgodrS5HFiVI44NBUbJzbjvmu1wz0Mz/1/msy11idpkV
	eV8CkteMPLjCYsMS8hwmHLaGAOParw4v2Z3+WUfnX8eUbzSViitRkBTk2xTWvTgONJKytsH4Oix
	x7IMCWy8WRyNuf6k2RicbBDRyvzX/q2KngOkG0dtaUpLHDafjjGUQ4iaVpQ==
X-Received: by 2002:a05:6214:634f:b0:91e:9664:6e93 with SMTP id
 6a1803df08f44-924366b4288mr34084366d6.25.1797431057617; Wed, 16 Dec 2026
 06:24:17 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Dmitry Sergeevich <desmitry@gmail.com>
Date: Wed, 16 Dec 2026 19:24:04 +0500
X-Gm-Features: Aa3M54rAkSPa0zOgLYViT69-u-Of8kamJDMT3sClZUVJuM2FMFQrS6Q2RVFU6Hg
Message-ID: <CAB6ZMDxrpiidWWaRKa4C1B5rOVJCR9b1oT0YjhB-=V-GCuoyow@mail.gmail.com>
Subject: Re: cdc_ncm doesn't detect link unless ethtool is run (ASIX AX88179B)
To: Oliver Neukum <oneukum@suse.com>
Cc: WGH <da-wgh@ya.ru>, linux-usb@vger.kernel.org, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

This is about the report from November 2025:
https://lore.kernel.org/r/1c3f0582-4c92-41b3-a3db-5158661d4e1a@ya.ru

I see the same problem with the same chip (0b95:1790, bcdDevice 2.00),
and on my laptop the cause is USB autosuspend: the adapter is suspended
before the link comes up, and it does not wake the host when it does.

TLP enables autosuspend for this device (power/control=auto), and my
autosuspend delay is 1000 ms. I polled sysfs while replugging the
adapter. Times are relative to "register 'cdc_ncm'" in dmesg:

Autosuspend on:
  +0.7 s   control=auto, runtime_status=active, interface up, carrier=0
  +1.8 s   runtime_status=suspended, carrier=0
  ...      no change for 39 s
  +41 s    I restart NetworkManager: runtime_status=active, carrier=1

Autosuspend off (control=on), same port and cable:
  about +2 s   carrier=1, and the network comes up by itself

The device advertises remote wakeup (bmAttributes a0). It suspends and
resumes normally while the link is up.

WGH, could you check power/control and power/runtime_status of the USB
device while it is stuck in NO-CARRIER? I suspect ethtool helped in your
case because it resumed the device.

Would it make sense for usbnet to hold a runtime PM reference while the
interface is up but has no carrier? That is only an idea, I have not
tested a patch.

Kernel: 7.3.9, CachyOS build (clang, LTO). I have not tried mainline.
Workaround: USB_DENYLIST="0b95:1790" in tlp.conf.

Disclosure: an AI assistant (Claude Opus 5.5 in Claude Code) recorded and
analysed the logs and wrote this mail. I replugged the hardware and
approved the text.

Dmitry
