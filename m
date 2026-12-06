Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796596590;
	b=2Jes0nwRfNhI7WFUejNeM50mYHLQdSXFpD1XOHeBeQT+EwDxmPwu74IJ7hD3bXhuVgCg
	 spe5UfafVGa/D/I0MfXxBdkjAWbO4dpj7ZvjflYR5rBcFrTSiqflrBYp8Hhx3I2fssF72
	 ciOcKhw4CNpaD+wm6CzWqUaFNolFLlBjLkhS93UI6u+0/oozttmN6TRlJTakU6OHY+jxL
	 RMNNeCd0c6Nk2DMkb12GdZO08mvr3DB6lUn76JE4gAwMM+E4aW8km+82tSkNFdn/29V4X
	 niPLWJe74+fEyrKw8sHoAyKPS74WuuvtdNxQHdmTwvg0KVnQGG3Z/3No0IRb0+wkUyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796596590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=g/+CswSt+R8Ayvpgk5fqTIaxjVZE6V5V9EIcEN4Ch8I=;
	b=hJQR23A0UjkoxytziXj+amsRYngO7piD1oQOylGjmyXqpJRY68KT/yWLwKq/DecRjHuK
	 2vAHMf/gkN8ICbA5fRnBaQ/wCk+N1pkuxlVhMD7MX386SVuEh5Bx+HX7vooo0rqH/f9DR
	 YcKm7vFI2rXCWOUuynxs8QWFghTl5e+NzeA87ZGqGvvMGWJ/eFTFlj+erW3PQX4KxfJiR
	 txB+DpX0B3KoRBSqtmLv5mV1Q4gl9/75IZbzfc8KdhrJqcXBC9dgwP4qLB8/r6OVo5rF6
	 jk4RnKYr+lKIoIpa7sDVAnJsbsF/1GsU2SMnHZ4fFcSIqzM1+fOlyp9ClRwgc/QHK2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZKu8djCW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A05B0606A31F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 22:36:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A05B0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZKu8djCW
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso3689023a12.2
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 14:36:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796596588; cv=none;
        d=google.com; s=arc-20260327;
        b=SA4LIb13ZbYoS8oKvy85AfUIHyUdwNANUf11bKs8nZjDnfPxtA1izUhAbmVPs2EGjo
         2W8IWHQH7CI60ep2AnMaL8o6aaJyyWmoUow8OeYzNZm//06sRBV56WrkSxP5FrxhTFbv
         zHC5pvMErTmW2C4JY7o62fvLnJWMr2THPBKpQHOpAb2vb50Zfp0FVz4bwGlCG3fhhZCC
         Faws3tI1jZtej8bPJuRSuQ8a/vi9XOoYIkWR4bW6C9kyejKDwOhfUrZGejHhBVkR2/VE
         TGkyrGUkN/z0lbhA4glgn1sxZGjlXBDslfJyuyIcrrIBrVTPprEL2kK+S2JYpV5J6PnM
         k7Jw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=g/+CswSt+R8Ayvpgk5fqTIaxjVZE6V5V9EIcEN4Ch8I=;
        fh=DVbjBTkJbILE3ArYYnzO8ZzFY9vQJO7Q1B4wAxLLlZk=;
        b=Ap5HbyMvnLNZE0Uf2oTiv5vPxiPot3Dm6C4mt88TkZnZPPaB9OWaqv/ewmgpyf7eno
         rBkO73qejUH+jRb/xigNzKTWPc5e3+01ocrkb9UJUcLFS9JMpfA1uzPjCm00WalFw8ed
         XLmW3hGCaJJdnSwo2O0K8MDT8/tK8WWSfpdn8Zqhudt7MCC7YFCtBFegNtYd/f+lfTTN
         /IT3HXzf0riM/DSykGbpvaxJ4F5V4+gv2aV1iisS4oGIB9TyL1854AXuOytmbe6+h2KX
         kVvNUpmmDJwd6vWnsqJA90QXTV6yjQKIklBZZZsb1D0iuxP6supfkeua/L1vSiP5ENbI
         6MRg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796596588; x=1797201388; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=g/+CswSt+R8Ayvpgk5fqTIaxjVZE6V5V9EIcEN4Ch8I=;
        b=ZKu8djCW7jjusdglHdujHdb/QECDGbYyOdwGMJk6yoZ+VXUGKiOCme3DZJmj6Ot3aE
         WgYwcfL8IzNmGIx5PpWNnYGOXwOMr1/gXiwBs5PkdXipde0bLdVGMnvoCUkwe2BMZKB+
         iGueaeT4vycEaKc9ZtCxpFWqyF6maeprPQxfPKd0xVgmekIshPXIS7IbNGuI8B91qaoy
         QTWDmO+6vlQust7EtlqNAsaF8HveGoHgcUVp1wCiRxnlT3nSpVay/50u0GvoXTUM+Qzw
         ei1p5ADtBSlhJqdx87XZSwuoeOjkPWD4Rc+S6xxUXDplrpWXtLbpj87MritFzHAvMEux
         Nafw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796596588; x=1797201388;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g/+CswSt+R8Ayvpgk5fqTIaxjVZE6V5V9EIcEN4Ch8I=;
        b=tWOsF0Ahy2XK/nUailD2pjxKDFedu5oLv57WDHvwcNyZkkl9mKQ0YSCa5I6Tqf5Pv1
         rcDqdpTJaYv3qZ7vDtM5lluMBfZDaCjyPlbkYGrlHibAtN+4yf6rv0NKE89nB1ser2na
         QhvZnDnmJwwALTPnu6ACrMIwF+oINSGaZJ+zkaqODS3cQMPc/zJGbXieayI9GcTIobx2
         w7U/xgH9CU3rzdk2Z+GfDqmO1k2VMj+lfr+egli6brwBdXgGdXjc6e5hHGdXdTHf734u
         zjLrXS92cUhjzpl/eBQML2HFDviF+GX5P75mSAglPJtMCK0G4Y+9QJdz+cbLlAUF4+XI
         O06g==
X-Forwarded-Encrypted: i=1; AL+hErF3M93JTittfbvJhHS/aHbF7T+ipj3AtW6WsqwYKles/m8DVxN5BU4MXCjzh/ehvFU6FhB9/Us=@vger.kernel.org
X-Gm-Message-State: AB4q+uECbxpFcpbGg1QmERLmHgAuhvMSUFxHe7p35uUMMm9nh/OPpL9G
	MOkpLA/qHDN/eSyComPqf3iFZlKLF69g6XaOk5JN7zpTkxalbn8lvvFLq52h7+EXdRwfwdscIby
	Xd+nTQMn8vJzop94dKswHOUb+RB75uZw=
X-Gm-Gg: AZFdTZdy+je1BTDs6rYrcejLNMDYa+EGWn+axzprXx+ME0YQlyXtgL0id9I0kJdHYG5
	GPwj6h16GCYHzLAvm0SUWNdrYtvpP7mK1WDgFn7RaFx22Ewk++GOvWqruaZTwT5tTfXmEa0iEmM
	0vyPMRokhn67/0URmkcjpv/AOr5s3E+x6JctX/iBKZkTUNzNVdhylptnM98Yh857EhPib3UJCGK
	EVYxo8UPudEIDdkkOKWsu0cYcUe08PtSGG5qjyOL480Ft32GxmFV3DeXby8cfRA01pjVS2TZDy4
	z0BkebIFLD23efmbww1EEBPoUHbq1tKgDw4hlL9Na4I1KUiR2P6V8Oz36l2vhZDoKge9xPmHlJQ
	cMGE80b3sE3aMmwNQ71K16wt7tl64gwhNkoBC31Apgo+4AqDvgS+xr2wqluVFyk8pOcm0gsQ+xU
	rLtYbZHPc5aGDfbGuLmPsWpAlNLTRnqtWqWAf9v06+f/MwfW+Q
X-Received: by 2002:a05:6402:5d4:b0:6bd:37e2:d100 with SMTP id
 4fb4d7f45d1cf-6bd37e2e3d1mr354360a12.5.1796596587842; Sun, 06 Dec 2026
 14:36:27 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Herman Semenoff <germanaizek0@gmail.com>
Date: Mon, 7 Dec 2026 01:36:50 +0300
X-Gm-Features: Aa3M54pWZ1Qe2y21M-6N4UTmaRenKdCbpV3WpOjAuA2sod2SfYCVF3xLxzjBggw
Message-ID: <CAMnMt5boXSTna1yKWvapcAT1hTYnW0gRBcaoyUxqCspEntmkdw@mail.gmail.com>
Subject: [PATCH 0/4] netxen_nic: TX/RX data-path optimizations and helper cleanups
To: Manish Chopra <manishc@marvell.com>, Rahul Verma <rahulv@marvell.com>, 
	GR-Linux-NIC-Dev@marvell.com, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From 7f80b0e944138597791ff3f45a2fc3d530983dd0 Mon Sep 17 00:00:00 2001
From: Herman Semenoff <GermanAizek@yandex.ru>
Date: Sun, 6 Dec 2026 23:40:11 +0300
Subject: [PATCH 0/4] netxen_nic: TX/RX data-path optimizations and
helper cleanups

This series optimizes the netxen_nic TX/RX data paths (tested on a
4-port HP NC375T / NetXen NX3031 adapter) and modernizes legacy driver
helpers across 4 small, bisectable patches for easier review:

1. Add BQL accounting, netdev_xmit_more() doorbell batching,
   skb_tx_timestamp(), and napi_consume_skb() on TX completion.
2. Use napi_alloc_skb(), add tunable rx_copybreak with DMA buffer
   recycling, extract a shared netxen_rx_csum() helper, and prefetch
   the next RX status descriptor.
3. Add READ_ONCE() and dma_rmb()/dma_wmb() barriers on ring descriptors
   and doorbells, cacheline-align RX vs TX stats, and check
   napi_complete_done() before rearming interrupts.
4. Replace deprecated printk(), strcpy(), sprintf(), and split DMA mask
   calls with dev_*/netdev_*/pr_info(), strscpy(), sysfs_emit(), and
   dma_set_mask_and_coherent().

Benchmark results (HP NC375T / NX3031, PCIe 81:00.0, eth2, 1000Mb/s Full,
peer: OpenWrt 24.10.4 (Kirkwood Checkpoint L-50) armv5tel Linux
6.6.110 at 192.168.10.1):

  Test (eth2 -> 192.168.10.1)    Stock                After (Patches 1-4)
  ------------------------------ -------------------- --------------------
  ping -c 40 -i 0.1 min/avg/max  0.134/0.163/0.451 ms 0.132/0.163/0.466 ms
  iperf3 TX 1 stream (6s)        321 Mbps (229 retr)  328 Mbps (240 retr)
  iperf3 RX 1 stream -R (6s)     479 Mbps             470 Mbps
  iperf3 TX 4 streams -P 4 (6s)  356 Mbps (534 retr)  364 Mbps (312 retr)

  (20-packet ping run: 0.148/0.175/0.233 ms -> 0.140/0.161/0.242 ms,
  -8.0% avg RTT; 4-stream TX retransmits reduced by 41.6%.)

Herman Semenoff (4):
  netxen_nic: add BQL, xmit_more doorbell batching, and napi_consume_skb
  netxen_nic: use napi_alloc_skb, rx_copybreak, and descriptor
    prefetching
  netxen_nic: add DMA barriers, cacheline-align stats, and fix NAPI
    rearm
  netxen_nic: convert printk, strcpy, and sprintf to modern helpers

 .../net/ethernet/qlogic/netxen/netxen_nic.h   |  12 +-
 .../ethernet/qlogic/netxen/netxen_nic_ctx.c   |  25 ++--
 .../qlogic/netxen/netxen_nic_ethtool.c        |  17 ++-
 .../ethernet/qlogic/netxen/netxen_nic_hw.c    |  28 ++--
 .../ethernet/qlogic/netxen/netxen_nic_init.c  | 131 +++++++++++++-----
 .../ethernet/qlogic/netxen/netxen_nic_main.c  |  97 +++++++------
 6 files changed, 188 insertions(+), 122 deletions(-)

-- 
2.55.0
