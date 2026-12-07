Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796684928;
	b=kerry8pY+gERJZtbXMc+9yAf5wRUR0i7AeP0uemfbBeqYFaUs8qK7cRk+nd+CuGIs5Ge
	 Z0LmjR0tpgKt/1VwKXdwpAzb48a0FUGmwiQVrRLDzQEafaVrPQ9JMx7HmUJhm8AxPiYvF
	 zR6FiNbbT+v+QMsRKywsukH+SKFkFQnSXp2qeRkZ5AJo++nPBZA5GEpCBCRHnMkH8vNvH
	 U8hC4J+McxJen0ixLNQFHtMEI1ckMxNqTqMn+UJVchMJqK1EpQ//iJ/5Lmi9juZChQy6Z
	 o0hCYbWyVqGh+9Ko5f4qR6aaNKM+N1InN3FP+1J9s9ZL1G+yBY2Fa+Xm3uFm5hyIlgQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796684928;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=yE7IdOsCRqNgy7VU+1k6qhtCdtUpKpzaAb1EhlfBrus=;
	b=BBaQssCZ/j7EBgbNdOG0rimRh7qjIqFxR5Gwf6UiFnoqj0xXs0bnB/78ailYIhymwBIv
	 dAd4BGu6i7kcK1kVNUXRAajbqcZo+HHLJ+WvDrFJybQv0qJTOON4g6SYHO9SyWYwXLc9y
	 /mP2ulilAanw52ggUcK/uBiPVkg+bJDDgyC/29IMnlvxSQ4Tij6j/RWgGnJ+dPHjuWlyd
	 uVEFLctSlJsQy8SJ9HX7RAETDSLvXNLjdQNmXp0tLcMHxJ4fBqELB6ntEyqCYOKUlfDGM
	 MsNhc/izdkFJMm/NqDjCafjgZa7WYzHAx7lRa6WfZJ7xTZmtmRrUjLbkghsSuoLbp8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IP61bDh7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C6D5606A32D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 23:08:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C6D5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IP61bDh7
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6bc0eb8c77dso4079911a12.3
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 15:08:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796684926; cv=none;
        d=google.com; s=arc-20260327;
        b=egKFWK94NILJG8SKsEXLz7iq9WC3rybM0qui9LKZUDLO9Q+BB5BI5bYXdm1/jxUFyp
         gcKe9tNg9cD1DTNqwtqlbH6ANU+XiDfNyEHNoRMElZdgO4oCAjN+4EydstehC2YAFJfh
         qvg8huDNkA+2+ch0KtNfIqVBqqPfSwcxg3FX4ynIQRzvWdALTvS4qVefrUnSqIx4f0rg
         rFf0KlamMTUZe4fA5/CTkya+8aUSWdr6V0Xtm24HYBnOjpZg14GIj6oII8zdl3NfWeqE
         3TwT7yAUQ8sHUP5nooT87LQqPM4aLEgtTSEKoJh8MwRUo7YUqEeAAQv5ZoNv9o6rM7wh
         6mJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=yE7IdOsCRqNgy7VU+1k6qhtCdtUpKpzaAb1EhlfBrus=;
        fh=xorfKm+tAPBc3Riro2Awm1j1gfTX4c89Z1jbOrF3lx0=;
        b=sQSUMuWQmdhTJ6cGHij79OHlXLtEiQ4RIsUJqKu9pGgAEyjAE0+auiCzHkimL8RSz7
         shEFVovteoWkqiRBjbIwLuEWKsF0lueRLuS7gd62EvBIT3GnoMt7/VKxWsUdTk3A6bcE
         KVSJDV5bBLuYpfQhD4brZTWX9Az0ZiQZfdIG5/mnxDofp3X4ZZg8XUc7rO//yeXjzoJa
         2M+NzcsWz6TUmHYWYbMDnyi9J5vmmv3JJopSrUlvTHXp9j61wFpzjjZVxMOcGJkCm9DD
         YmD/GBvh33FK9rRa6s/UPmAddU4D1lv1tAywaHHsPlg3PEYW6V8Olefv2XsSzW4n+dI4
         iaGA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796684926; x=1797289726; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=yE7IdOsCRqNgy7VU+1k6qhtCdtUpKpzaAb1EhlfBrus=;
        b=IP61bDh76sTSvnIG8zAfO9xohglhG4y3riJ221XOH1G/gR1tZyZipX5161mHssEiT/
         MR4OZ8zzNyflPipiatnNncY9imqmtLknTakclzxe7OH0Te4HLmrJTjJELnfNSlPAGiGO
         D+ZpzIelhh6DXIuup0P2ACszAVegJmi8Ks/DuMihyfYN5TF7rbuC2q+8Jy9zhvUEUCnE
         YZ+zFVZ6JfT03vccJmXWz1qtXBnuaxzejJedzYve1IdPvFH2j0KZVIRYX3/BdVxhFrsd
         ay3K1OIWs6QM4VelyzXFJ/Y0qM8vbbuEdTNEP8nCnN3A2eNmvCNp2Cz24a+c/dRLG6iF
         s4Ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796684926; x=1797289726;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yE7IdOsCRqNgy7VU+1k6qhtCdtUpKpzaAb1EhlfBrus=;
        b=MjksmKMV7V7cZ8dMt0oGvbsu5xCvjS7ghyJio0jLSgH+ovvmV6SUKODUKiO+aiTatx
         Xjbi/6LYUqCeVmtJplla9NjIImk5y+j/WOi8omUNPy2u2FU/maILx5k4Bu3FUF0WiNX9
         KmRkEJ19kaHtBMEcmv8TajJRkMzGoQkjI26zFFxTRbVRWNvl7LuPfdJgaaJvU7Pm2+ln
         H+UiQH8CMZARatWXzWmz96Hs+n/6eDs8tcLe/Hx8390K9XHAHTIrRPR1HQE4ugFBENQ3
         udFF1PlpUWHmxDq0xcRnPY4djFTRQiuYYZn53rkMmFKuRCZPcfltrpg/n8V4bw2qXFRz
         W3Jg==
X-Forwarded-Encrypted: i=1; AL+hErH+hA7fnZsfJLYu829vET8rS1kHKc8zdx85kiZCz/WQ1vRZ0VGjbk+XWXSsNdnzS+gWL0ns9f0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGj09L7VIrKAq4oSyb//OPtV5Mq+F8fyXrJF4iVkucOFUVHQR46
	/HS9lb8+jw2+T4UUlOWsIK5D2jI1vMFM1oZtXS+HMIK4p4JyrKK6MfaH+wf0BB/zF+vNKTrTw2J
	WMy5HpOK6txejkbJPl1fD08wk54QTaOQ=
X-Gm-Gg: AZFdTZdFFIqtgrjnjQkD0hNhv1N9Z4eZhtXkSHynrGpevARJ9jPteSY0qqZqWFGeyNe
	nHSN5hzzOcYIxFfNe1nqh2B+69YGwRRlYBKP7LIQmXaKoONu/RAMyfcAA9Elzy6Sjlf4/D42t5T
	qluvnIXZo76vW9AmdabCYXd8jrF1J6vkgzclZ9L9XAnXBk6iAZHKfdoG6gGGyeKNRjcAxDuCant
	sXQ4zOBq+SiNxxFyZgmVtrZF3omMhQcSjM46NUvoRoNIqjDQpvMHDZuPxDVztjWoUGdhokwdyf5
	xU92ilVUustiAvfI8vERU7l2nQPMuZkyDFTWAvsaVUXBKVpUYC8kUzmk5bi44i6hRDs+mW5qbyS
	gLcb0WG0/3Qrh5888qnPztnQXzUgeiQU3qOsp+RCdGfCPY6CyvBSmzWWnoK+Xinilv9HhuFT1ae
	5tdCoaWGxkh46Cx/CxjNjhxH1cveUJzKgR4bPmXmklzA1qBa4U
X-Received: by 2002:a05:6402:2812:b0:6bb:20c0:48f1 with SMTP id
 4fb4d7f45d1cf-6bcc1d0a34dmr6753435a12.31.1796684925939; Mon, 07 Dec 2026
 15:08:45 -0800 (PST)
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
Date: Tue, 8 Dec 2026 02:09:09 +0300
X-Gm-Features: Aa3M54q1gCKeLdPwPQP83_xd5Mc6MOdN04A5wMBL7wvoUdNVRkoLDqKhE3SOJjE
Message-ID: <CAMnMt5Zj9y5BmdKP=StmG10HJ9SH8AjG6ZqU4ZiXsLyZhZSHWQ@mail.gmail.com>
Subject: [PATCH v2 0/6] netxen_nic: TX/RX data-path optimizations and helper cleanups
To: Manish Chopra <manishc@marvell.com>, Rahul Verma <rahulv@marvell.com>, 
	"GR-Linux-NIC-Dev@marvell.com" <GR-Linux-NIC-Dev@marvell.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

From 0c802cb6aceceeb6d63ef3cef31b377bf7bd0019 Mon Sep 17 00:00:00 2001
From: Herman Semenoff <GermanAizek@yandex.ru>
Date: Mon, 7 Dec 2026 17:21:13 +0300
Subject: [PATCH v2 0/6] netxen_nic: TX/RX data-path optimizations and
helper cleanups

This series optimizes the netxen_nic TX/RX data paths (tested on a
4-port HP NC375T / NetXen NX3031 adapter) and modernizes legacy driver
helpers across 6 small, bisectable patches for easier review:

1. Add BQL accounting, netdev_xmit_more() doorbell batching,
   skb_tx_timestamp(), and napi_consume_skb() on TX completion.
2. Use napi_alloc_skb(), add tunable rx_copybreak with DMA buffer
   recycling, extract a shared netxen_rx_csum() helper, and prefetch
   the next RX status descriptor.
3. Order RX status descriptor and TX hw_consumer reads with READ_ONCE()
   and dma_rmb().
4. Separate TX and RX counters in struct netxen_adapter_stats onto
   distinct cache lines via ____cacheline_aligned.
5. Check napi_complete_done() before rearming interrupts in
   netxen_nic_poll().
6. Replace deprecated printk(), strcpy(), sprintf(), and split DMA mask
   calls with dev_*/netdev_*/pr_info(), strscpy(), sysfs_emit(), and
   dma_set_mask_and_coherent().

Changes in v2:
- Split former patch 3/4 into three separate patches (3/6 DMA read
  ordering, 4/6 cacheline-aligned stats, 5/6 NAPI rearm check).
- Only call dma_rmb() in netxen_process_cmd_ring() when
  sw_consumer != hw_consumer so RX-only interrupts skip the barrier.
- Drop redundant dma_wmb() calls before NXWRIO() (writel() already
  orders prior coherent DMA writes before the MMIO write).

Benchmark results (HP NC375T / NX3031, PCIe 81:00.0, eth2, 1000Mb/s Full,
peer: OpenWrt 24.10.4 armv5tel Linux 6.6.110 at 192.168.10.1):

  Test (eth2 -> 192.168.10.1)    Stock                After
  ------------------------------ -------------------- --------------------
  ping -c 40 -i 0.1 min/avg/max  0.134/0.163/0.451 ms 0.132/0.163/0.466 ms
  iperf3 TX 1 stream (6s)        321 Mbps (229 retr)  328 Mbps (240 retr)
  iperf3 RX 1 stream -R (6s)     479 Mbps             470 Mbps
  iperf3 TX 4 streams -P 4 (6s)  356 Mbps (534 retr)  364 Mbps (312 retr)

Herman Semenoff (6):
  netxen_nic: add BQL, xmit_more doorbell batching, and napi_consume_skb
  netxen_nic: use napi_alloc_skb, rx_copybreak, and descriptor
    prefetching
  netxen_nic: order RX/TX descriptor reads with READ_ONCE() and
    dma_rmb()
  netxen_nic: separate TX and RX stats onto distinct cache lines
  netxen_nic: only rearm IRQ when napi_complete_done() returns true
  netxen_nic: convert printk, strcpy, and sprintf to modern helpers

 .../net/ethernet/qlogic/netxen/netxen_nic.h   |  12 +-
 .../ethernet/qlogic/netxen/netxen_nic_ctx.c   |  25 ++--
 .../qlogic/netxen/netxen_nic_ethtool.c        |  17 ++-
 .../ethernet/qlogic/netxen/netxen_nic_hw.c    |  28 ++--
 .../ethernet/qlogic/netxen/netxen_nic_init.c  | 130 +++++++++++++-----
 .../ethernet/qlogic/netxen/netxen_nic_main.c  |  95 ++++++-------
 6 files changed, 185 insertions(+), 122 deletions(-)

-- 
2.55.0
