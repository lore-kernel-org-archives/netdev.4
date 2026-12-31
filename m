Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798702649;
	b=N1qA+/uTsBwuVOczJIXkpoomNtDS/C3ki2y/qjkUAgPhGBnxs4FRooKmSjHgJQfCVNAS
	 UBs1OyT+c4C0YjH1mohZ/b7Y9ZDLD9swUB7zpN2pz6Dc2jn5mnz29nYnQ+oP2KSQ+l0yh
	 v5hwgBw5hJbzwyCz6Z0mStutsciv0vjezpZVJKCY+cgq1F7w/5w04otShxhbvQ7YMbNET
	 sJh2fYRgooy+WZbUsMsfx1aXtxExb8tLvGB0pwqQgn9u2IC66I5SX1aavOPYEPbfTkpnY
	 4KZtFaJEG7/0pUEoPYAbKjJi7AtzEEfpQuk34Xwh9eGD1cgFogFlGK/leLtrMpUN6UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798702649;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I6RkjOFz7MPunz0eWxPn8i9yjZuly6Xy4Qh6TEdoyeg=;
	b=fc74sY/KHi0bDjAbjmd42yWtJoPN7u2+c6ANxAF+pchNy0OJgzcyMKckSdP3y1Bw6adw
	 dJWOKS21nsWUrE7xJSrsRUwVeqg8g7ZVE+SrzH9XWZm5pyyiiTlLeplyQQI1ZWrxnh/pQ
	 dKU6gXuKpH9OHJl5+KlhEbD6MJ0tPTfi8czJBx1PoK4Nlxujgyyl43wkQ5Fl9E+TetWTB
	 FwTwWuoVBtzgK0avvXr9AxxabTeC+c0nfYh5fkmOYgW1sRLiperFg47cLYx0IKoaFb98Q
	 BWuRZNseDshV7woSpYlXXYKj73In2vtu0OdBdlnq560iCKQWPVKSjGsFH9ZxU/fdKYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DcF+MN+9;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCCA1606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 07:37:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCCA1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DcF+MN+9
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ccca948203aso2587491a12.3
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 23:37:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798702648; x=1799307448; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I6RkjOFz7MPunz0eWxPn8i9yjZuly6Xy4Qh6TEdoyeg=;
        b=DcF+MN+9vVK8jAfLvI0G0NfReEQOgNMS7DVscJ8IVCUCVp/YEZtknXZO6AumDjhgP0
         HS1oT+1vPlKrsp43kgjUfY+VLQOk7J6GNlGdgEFtBkIchP4rB+A6iZcZ4/dApLzNJMM0
         4I1LJYFVCOey1w7my/cBS+Pan3jLF6iLknY2aua3HN+FXZb+kQMOVprY1xMR0/+LQs2b
         eXA0r4R0uQCUQoYdHTZUncWzvz80axCCZoCix3D4J73OOikYmOG4c4B5RALcOmSTDm6H
         BFU9c7xNQ27IXFffQa/V3JgL22FXqwyMakNf05v/HubtEI2xK7/3KwIeV+HndG/FzLNQ
         rXIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798702648; x=1799307448;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I6RkjOFz7MPunz0eWxPn8i9yjZuly6Xy4Qh6TEdoyeg=;
        b=AKGVJpuLcY4MbTH0S8a3oEqqOpTJMPm4xnzxmAUCgJpcsptPas5iv/BxgEd0GRL95L
         8LLeCixfw4yzfxwOiIWf2+orOz5mLwSMb9o4kPIFhPb5PGX6G4IUjpemPIpGRcI2BqRK
         Geon3QKOBhHahOmfdvB9ME9X1uoJWV/rjfbsepulKLafeVwt9z4W+CXDdat6sdMpXeih
         5aAQjDx99h8EtlbDVcokzLnHEkYLs/doCE6+vhhx0Ek6PQ+aXJlWvsTIukbpjzLWYS5J
         jjgv25voe06Vzbi5uB9kMWZ4RSftdEeyHL+BF2MMlJbu6gUCexDC42nFBwG1049skFXR
         XC7w==
X-Forwarded-Encrypted: i=1; AL+hErGWO0VU5knS9jj1Od+mXpRIlnC4pVqrYzbJtLycxKG0NCMCXtpE8VLLe3dmCRKqtos90mqnp+Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZutnxVyv5Koldv+FHIaPrW8dPoZlSJh/h7PdbWUPZ5mRsyRB7
	HnZqk0TIgu3ENaRqHSfoGv14lju0aaLPq8bRkzmb0n+SyLyaMtUTNcjL
X-Gm-Gg: AZFdTZdEkEJHdBlfs+XaGKbZX5GvbCP49x9AsRZOuPGnq/Ktt6XpPcH+1D/vbaTIeth
	byBBwFVD0AbSJOCBgEhugEsLaf34Gah2Jyrz/XTKKaKsr5Oo+/JBzAO0FZBgbTqbC8gDNwL1BKC
	tdRdC8M5OSZjZv2Zj35qSytiC//ZEc8VDPEXurvBWq+3N4HpHiEnb/r4DCUzOFRaU3ZNkMHBNLi
	eYdWtG12PZhO5F7939ZvNrXqN6R3wAjQZOS2MwWY9LYOPsuTwzDeoCsHDvZ4qLRVXdO5Ww0xaN0
	LynglzHyvJiwdu0Gf1HAomSz24ec0jzzh6CmT+TP6KvinURuxOQxSJMlxjFOTrKtTlmwmF510qF
	YnjhPfzgGRMBTTUz6HwALy4Krpb3IIH+rubyxw2Cwszmm1JO8oHho+QWUtZoMDwO0PC7W60EoPC
	tFkQAD67ePymeWHYWL+R4TahM1enqNkaozffy2ptW243Im9lScQu2NbeDEiVqG2ZH0J7J89eo5z
	cCfVagWWRH5gDgxG5RAVhH+zs4yzNNhFkzOBzrTj2+fKdcPFhlv7GZt2DGGqjgklxkHA3K3DrHD
	jDpfU+yITa32+9XuhL0HHJl5D400Sc6+DgI=
X-Received: by 2002:a17:90b:528e:b0:3bb:fb50:21d6 with SMTP id 98e67ed59e1d1-3bbfb5028d7mr16903697a91.27.1798702648112;
        Wed, 30 Dec 2026 23:37:28 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246252457sm26555585b3a.22.2026.12.30.23.37.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 23:37:27 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Finn Thain <fthain@linux-m68k.org>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	netdev@vger.kernel.org,
	linux-m68k@lists.linux-m68k.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2] net: macmace: free IRQs and DMA rings in mace_close()
Date: Thu, 31 Dec 2026 15:37:21 +0800
Message-ID: <20261231073721.2236379-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <a365e915-a94c-bc1b-ce3d-bb627713b25d@linux-m68k.org>
References: <20261230071235.1412991-1-0xbeac@gmail.com> <a365e915-a94c-bc1b-ce3d-bb627713b25d@linux-m68k.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Thu, 31 Dec 2026 12:00:38 +1100, Finn Thain wrote:
> On Wed, 30 Dec 2026, Yuansheng Yang wrote:
> > This issue was discovered by static analysis and verified by manual code
> > inspection; it was not dynamically triggered. The fix was compile-tested
> > with m68k-linux-gnu-gcc 15.2.0 using mac_defconfig with CONFIG_MACMACE=y
> > (`make ARCH=m68k W=1 drivers/net/ethernet/apple/macmace.o`, 0 warnings),
> > and was not tested on physical Macintosh hardware.
> >
>
> I can test patches for this driver on the relevant hardware. But I have a
> couple of questions.

Thank you, hardware testing on an AV Mac would be very helpful.

> > Fixes: 8b6aaab8c8bd ("m68k: macmace fixes")
> > Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
> > ---
> > v2:
> >   - Add m68k maintainers (Finn Thain, Geert Uytterhoeven) and linux-m68k
> >     to recipients.
> >   - Disable PSC DMA before request_irq() in mace_open() and again after
> >     free_irq() in mace_close() so mace_dma_intr() cannot leave DMA active
> >     on freed rings (Sashiko).
>
> This patch adds a redundant call to mace_dma_off() in mace_close().
> Also, the existing driver does so in mace_open(), so I'm not sure what
> you're trying to say here. I can't find a review from sashiko-bot.

Good catch, calling mace_dma_off() twice in mace_close() is redundant.

What I was trying to avoid is mace_dma_intr() firing before
free_irq(mp->dma_intr, dev) finishes and re-enabling RX DMA (via
mace_rxdma_reset() or PSC_ENETRD_CMD) after mace_dma_off() has already
run, right before dma_free_coherent(). Instead of calling mace_dma_off()
twice, moving the single existing mace_dma_off(dev) call to after both
free_irq() calls in mace_close() should handle that cleanly.

For mace_open(), the changelog phrasing was unclear -- I only meant
moving the existing mace_dma_off(dev) call (together with the ring
allocations) ahead of request_irq(), rather than adding a new one.

As for Sashiko, that comment came from the sashiko.dev web review of v1
which wasn't emailed to the list. Sorry for the confusing attribution.

> >   - Allocate tx_ring and rx_ring before request_irq() in mace_open() and
> >     clear *_ring_phys on teardown so an early DMA IRQ cannot see stale or
> >     NULL rings, and unwind in reverse order on failure.
>
> The physical addresses are used by the chip not the interrupt handlers.
> How does clearing *_ring_phys help when there is no NULL check? I don't
> get it.

You're right, clearing *_ring_phys (and *_ring) doesn't add any
protection since nothing checks them and mac_mace_device_remove() no
longer touches them; the open/close ordering is what actually prevents
an ISR from seeing unallocated or freed rings.

I'll send a v3 that keeps a single mace_dma_off() after free_irq() in
mace_close() and drops clearing *_ring / *_ring_phys.

Thanks,
Yuansheng
