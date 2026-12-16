Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797414164;
	b=5anJ/Eyb3glkf/dXiwh+UTPCx2oOdbI672qWMh9WTP0VQt2axzRF5MVyhQ0VsFZGXwpN
	 soy8794m+kFyaef5YMtipnYwtnFxyVArFFV3kLE7WI2hMbykwlna4pXOqvfo/tLWqU9dN
	 2FOHYee71FtAmbHzN6QoybCfWxYP9PjidYabKy80+CS876MhL33VL8uoPkWLfyyULdSvE
	 Mhnn2AcaMw9KuRryBvS+cFEluD45af4Wz6FBbSsYvmHIaSuQZIpdjOhLnXV5xztUYfpcv
	 tK3tncaVyn7xoqMYX0UcV/0hLLMueVe23wBkXlaZrrUznOeIQaOHJa1FG8XDLC2knJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=5sCrB4zWLDFknSGxDPMBn5tQQjKvjosBQVAIXF2Hr4E=;
	b=Ttto24tBrLefj92WF+MfOxe1z5nd9bhV3do9jGsn1cNRJI0IB2TGdjCv7kwwdis0yn87
	 VVg2LQLpnX13OGIz4Sfh1Neu3LJ9wDj9SctXjBXCj5G2ad+r4Ys2LB8PM9PjxVAqstLVP
	 GUXuGaqyfnRokqKClJGeFrCaoiAFYbwDy4GMrjdZQGyFHdnYjHyk4HOxK3YwsAqPRBDq6
	 2O93i9RiegjuQWuJ9hKa7kfDepo52rHUQGfij+7AK7wchYGPLAsdJsH8y7opTL1hZoTL1
	 uQq1DuVYwnVcmM2YsOJDMohYMidOI5gyqliG2O1xx8818YaHVXou7z+W+d/3u2kjDKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GPk1cXg8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88FE3606A321
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 09:42:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88FE3606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GPk1cXg8
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f146d5607aso50275ad.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 01:42:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797414164; cv=none;
        d=google.com; s=arc-20260327;
        b=T9Uf80Q2WR4EJBqUNcMBMD5SldDo+meW3tOE1Jo2lIpbI8BPTEiw/wCBL6ijUXs6z6
         YDaz4lL8W8pThe43e5vjJQ6g+lL1uQK4Kpop8oCFXh2BkGzYZvQLGMKXEFFjApESdoQx
         nPaAZOynZfxEVyqu4X0wKsXHmQ2UqrMv5kKZsDKua9Ugod2CPJOoYcXY+qMbl4R9SbZb
         X2eKVTXSrQ72PlXKk9hI5rRYHcvt6eLKdZVqbB6qs94yde38OWZwP9Re6OQ5GN7cS7yI
         jkZTQV+rOz0C/HJn0DPzZ9vPjs5EwqLyhmRwLIbjf4qXi3TBIbrsuy0HioY8emBzxiYX
         VTXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=5sCrB4zWLDFknSGxDPMBn5tQQjKvjosBQVAIXF2Hr4E=;
        fh=TArQ8+pBvWUOrhiE4VcsgXFg8rRmJ3xGlyj6pNzbZUM=;
        b=Izy3/ej6/F+AKZA3LbxSH7QfPMJp21TcqOVRfRfpwareaO/V0s3zj0Mx2tZ3Gk3tIH
         Fs+jxRBbhpCuDisrg8qledFYv46dheqi5ROl+KTmF6U+nFq1uixw1DoLFxiJ/R7zvX8T
         SHLBtb9xWu/wr2dKucX+i46LBrKUQgc10Eq3OxYjXc046ZKWXedWajvy73kYWLDNnndB
         IncuUDloPEa7JYj8LEyWTC6ENfYt11QQpWDaJES8tv8MU7njAnavfZu9pqei7XirUr7A
         PnsymeRwIbjgX/xsiMzLZm8v8wWypOopOJdDnsEbH1eBgkO/Qyo7TDagVM/55pJ0gtmz
         qmKA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797414164; x=1798018964; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5sCrB4zWLDFknSGxDPMBn5tQQjKvjosBQVAIXF2Hr4E=;
        b=GPk1cXg8BhwJYD0siUDGTW55R+A0Mu3gmWbVbe2G2lvO7Lx6CFJ6XjJbNsEgpovVJu
         a5Y2aopWoahrl09WNP/RG5fYucEoz9YzkyC5St6JH2LEBdhS8N1dyPDNdH2L5Shu68el
         dR4gnlltV8SEjBupW6IYaVC6BCA76RAlZBk/b8EIS8LsgV9bNhNiHirTTcnN4p8gkmXv
         UcV5SLyI0/r9Lvkbpdahamg1lu++IFjMP2dYgqRxPX1YjCdMOL7sux+8745PoB/ZM6JQ
         qQUhm9B8mqkJvBocy89egnwaLgFdb4JZlzb1NuNrfD460r64HS51rDCdDYXCryYjc+RY
         LrXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414164; x=1798018964;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5sCrB4zWLDFknSGxDPMBn5tQQjKvjosBQVAIXF2Hr4E=;
        b=1USq2T0eGkYYBarmlpi5iuVlnCqh8PAnZKtsUJQBLJIjW5bRtxBLkXm23pmrRKmxs6
         Ym0qwBVWWx2bSdCjpyQodXWZQz9dVv3NETOe/7M+ELkDltr/rCyKojvLqOwacZWMTkFl
         /33fdcX36CpJ+37GlX3Pn64ZBf9Q9RPhxsuIj73r8KXa7bmhd7Y33svL7n4frfrMx33i
         u3PJCjb31y0DZ+BP6M3u/LDs9PUIkwpubzuQSvdBYHSM5BPXzL/RiIBnp+mcMHqCD8Tl
         kKG8Ws1VQ9g9v+98uznwOFNp250C2jbQltilnwiwMmwmzxncDSMMzCd1bE76CSaXpgpk
         TWhw==
X-Forwarded-Encrypted: i=1; AL+hErGtbSzZoFebF9BiT3kxu1R2gPFVsTYrI7OKwS4j/mj0UKhA7rNJEpKvuBBrltOST2d3E2//+W4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDXbTxUVTZYy3qfZoIbSVhCYpCLCjgrF7zB2LE+uSN5Dafzvw3
	IgDO/bocRX2TFP3beR9//ZqeUI3BK6E71mUZxTj/O95k1r6/dcRnPVzyl9jlyjEGGr/CgTPgBPL
	d4VmsjqJE5B1w46yMdjXX14oGVz+0nsQdMC0SID5t
X-Gm-Gg: AZFdTZfxGYI1JX+a9MnIaXjZfpPCTHAXxK+3HeR4f4F2ULTm4F/WrWPeHKG+FqhiHoT
	u4OPSJ7wvVgwRvP+yLila9/UGbelbsD7PMXH/gsDGsTTAd1sQDz5H2qDblbYMrZfTX1obZy0tJ5
	8C/uplhsTU7cescQE5sSZo27FDsG51QW5tJnv6OJymxZaamgIY9QfFmGgu2vxYjQbt/ETaYsPte
	8A+vH+iJQQ1yd8MIsr4ISSovbegnYeAFsDK/TabF2ue0dlLPQ+bRySY6mgPiYFgi5sn+uJeOGCc
	dL6doUPnG+hdsCaXQn82ja0UUjG0Hk4JNXQBbhOv/ridXynwMmvIj1cq7jCkLZfI4hciUuYZZ8B
	mOdvru791gWSBWutW7tGfp7a6EYuXrTUr8AP7IEA9SH649ZYhdZpE42jA7WsyR13Hk2xnATbNOe
	teB/jckLbR/T8O5UUM4w==
X-Received: by 2002:a17:903:3b8d:b0:2f1:b826:1fab with SMTP id
 d9443c01a7336-2f52068fccfmr2004985ad.20.1797414163395; Wed, 16 Dec 2026
 01:42:43 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261117145522.1910636-1-stani@google.com> <20261117145522.1910636-10-stani@google.com>
 <DMXTZHJA6OGI.3RFGSK5SE9RUF@gmail.com>
In-Reply-To: <DMXTZHJA6OGI.3RFGSK5SE9RUF@gmail.com>
From: Stan Iliev <stani@google.com>
Date: Wed, 16 Dec 2026 04:42:31 -0500
X-Gm-Features: Aa3M54qPEv6ZtbHmVtFcsgIzcI4JMPk3n0zo8xNnusTvU5Kb2sB2A4Fzw1YLNUg
Message-ID: <CAMGmCKfqeobmRBDcZQnpm3pTn-YmU=8BEkf-46sVYO+ThmD3VQ@mail.gmail.com>
Subject: Re: [PATCH iwl-next 09/15] idpf: psp: add support for psp key rotation
To: Daniel Zahka <daniel.zahka@gmail.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>, 
	Przemek Kitszel <przemyslaw.kitszel@intel.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, intel-wired-lan@lists.osuosl.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	David Decotigny <decot@google.com>, Madhu Chittim <madhu.chittim@intel.com>, 
	Emil Tantilov <emil.s.tantilov@intel.com>, Sridhar Samudrala <sridhar.samudrala@intel.com>, 
	Brian Vazquez <brianvv@google.com>, Li Li <boolli@google.com>, 
	Alexander Lobakin <aleksander.lobakin@intel.com>, 
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue Nov 17, 2026 at 5:15 PM EST, Daniel Zahka wrote:
>> + rx_gen->cp_gen = cp_gen;
>> + WRITE_ONCE(rx_gen->gen, psd->generation);
>
> WRITE_ONCE isn't paired here. I'm guessing the Rx code in series 2 will
> copy rx_gen->gen into the psp skb extension, but that would likely not
> be correct. The generation field in the extension should be copied from
> Rx completion metadata. If such a descriptor field doesn't exist, then
> the key_rotate() implementation might as well pin psd->generation = 0
> like mlx5 does.

I would rather not pin the generation though, because of how this device
rotates. The RX completion has no field for the device key, but the
packet has: the key phase bit of the SPI selects which of the two active
master keys decrypted it (the phase bit alternates on every rotation),
and the control plane returns the generation of the master key with
every RX key. So the driver tracks the PSP generation per key phase,
separating the two live device keys instead of stamping a single device
wide "current" value (unlike a completion descriptor field, a packet
still in the RX ring across two rotations when its phase is reused gets
the new phase generation, which fails closed for the old association).

What it buys over 0: on this device the control plane owns the master
keys. It rotates them on its own (the driver gets an event on the
mailbox task, which can't take psd->lock because the lock is held across
synchronous mailbox requests), and a function may not even be allowed to
request a rotation. The PSP core doesn't see these rotations, so with
generation 0 an association of a discarded device key keeps matching
packets of a new SPI with the same value. In v2 the driver advances its
7 bit PSP generation by 1 whenever the control plane's master key
generation advances (in both key_rotate() and rx_spi_alloc();
key_rotate() restores the driver's copy first so a failed rotation
doesn't advance it). For core-initiated rotations old associations stop
matching immediately; for CP-initiated ones they stop matching on the
first rx_spi_alloc() under the new device key, even on the -EAGAIN
attempt before a new key is handed out.

Thanks,
Stan
