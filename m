Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796193069;
	b=OJfGUwhSJjPi7EYkHIZU/nTGAMrSH/Ds4uXaIBzh7DLqq7UncWCM0oZckl/5kFKccQ1T
	 B2609JEr0IN0XlJ6N6R91JEXR2nJh0JmHALv2U9HjL/qixdGHSq1i8SbJZzbc3auCHio+
	 McyUsSTAQfySA1YFN1/mfDSRS4iDOwm3jrkpK0ryRrkq4QaEBoJYWu40LePJcQ2BFmnGp
	 Z00xop3FdOfntSDacAmM2PF7ZQHnWA8tVbk0QigQNwqmp/eryCjYjDR+zau+jNMCVcYvQ
	 y/gw9TLVXReTGMYs9855KBtBB5CkoSBpIZjMmYWhqcfh1hECIqPBOGgukKBsyZ3ti+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796193069;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=lGSU6Pv4ES8cRBDKWGGIRtk/lcdlnsG8k4E1IFzQNBM=;
	b=fHu79q5XLKcFAyW8Ib59eRirPKSdoNVLVpBKKX2WHnHNa13D8NAN+ZtYZbZyFOtCv1gx
	 roc3eatojqdhr2tsbKrKF4ZAE1NqReog5s+hLRPQsQFAFRDT3q2kgXyM/P5wtuUZHPG9A
	 pSCVCn0c5oOHAfzY8f3V+wWxm2UaXTbeND4Ex0c52jwN4EQVlLhKMsoYkP/TyVn8tSd0I
	 YlwayFRWxJJ9/DeNdgHZCk90VxkUMFOB1ahBmzA7z+xtTZQPxACIDwZ0UlqZXJ81RFKJz
	 5iUUhwYn6QStcixI8T6tnacFROw6s8Qhn6D6hkQ3QUjNFpQX5lSH4PnyQ0WCHvRM5SA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hL5oeKGd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3C26606A31A
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 06:31:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3C26606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hL5oeKGd
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6baa6f27904so13948397a12.0
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 22:31:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796193067; cv=none;
        d=google.com; s=arc-20260327;
        b=Wy6rEMY7HJq1dmR4xMhf9PpfG+3104LU4yXjKaZmstm6gTEcqCXLW3MnTDdkcLKCPN
         uJWg/amzyqzNcn2Zdim3kVi56dR4SeH8G5GLzXCRewjbrxBrVLU+5vmzQG6m/vfTNUiy
         ZWINwGuWSs0PuOOLb1eTHKQE8BLvtHQr0sMXSn/ue42KZl5EMW5zqyL+snuexzxbce0H
         pE0qp2fkxUXeld9ywEmHqFRxuNDwm8pnuz1cyToNCZGsnNW6AZmcyz4SsnXN/woYfG6x
         UlMU0zOlb0efg5eTvdb/amWMrsH2E5NFpUqr7onIyWGrtfVzDMuaLWhA/CuyuHAE+szq
         hIng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=lGSU6Pv4ES8cRBDKWGGIRtk/lcdlnsG8k4E1IFzQNBM=;
        fh=nnLCzgjIOsOk9LsjvmQsfgzfhtn1Qks9A9Lvkv+CjoA=;
        b=NCLIxWZ2SUGqrHeVhLqeBajp6GnsbByxr3l/TOFyzsyJ9+b9OFlbtxsHzRnYocV5JC
         gHvwc8Ht/TRt6wVTZF6hfJBU39XQds3+mOhmwbiOMqEveSzvx1fyNaQQX4kKcA9qdSdH
         EA+aHZH5a6hK8CsgrxoEhiW9bOA93Z32ZF9pjpPMXwlty7Bc71zLTCwvMfgmuumuYkM+
         JmeT/be4aEggCyqmhX8su+KOsSlQ579BK8+eJgz6X6AQC2UfFHPM7++LKNfMr4e/FvTa
         VZeNIimgexs3coZz3TQKFGjj8qiDYCFccZzbQOPnqHCThDel98Z63r4Y7f13aziQRcg2
         Jqbw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796193067; x=1796797867; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lGSU6Pv4ES8cRBDKWGGIRtk/lcdlnsG8k4E1IFzQNBM=;
        b=hL5oeKGdZbhkYLEOTSAk0RecKoWwCzP64FLF3RhLVSYknXo3fxXil8fb4vCvQjfaWe
         iNsP4GNIv55fS++a2ktz+PI444OcBo3OYwEadL0xvLhoeJs06hnNrECmqbnXXlF/sxDE
         lQZPrv+qFWljacOtK30hOH2NVGXmduqlrBBGeWwz2oIl/xRWQogY6TJTcX0OSbw0gPQ+
         TFV3IFzuOiL73T1bUgCWVh6pdrbj491Xn5rJ4JGg8/OwRlOV6mZLkND7ThePfkWeTQAy
         sYN+WTzQe6xgSu2txFTeN4IFOOwm/15mMX05huqaeJK8yJhArw6f7z3JKB2y+stX761e
         BFSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796193067; x=1796797867;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lGSU6Pv4ES8cRBDKWGGIRtk/lcdlnsG8k4E1IFzQNBM=;
        b=cIVESpUBUyn4WWxAnqeZlo44qCL++I7HJSsWGqqpdCmh+BJTq2iPvwwvJV4X04KPU4
         M3UieCd2z3JLD/F/J8/8twjVjYam8S5fQW8ye+ptYQ88LtXvQNJDK3M+Yxzgm3R2bJ02
         6cL9+K3OIDAIdgD4YI6A7ufdJBjYHDAf85JTmQ2I8+dgoSOCm0knrKpN0xE2sCfy9skP
         EKhw3vrD42q0r1gtTQdOfXFcmwX9l3+aeEYBB3xkRu8C+em8K/yOdetkIvAYQD1S8GSf
         gCKbCc9BSX7HgeiEip7Vb+QmeUIeVmz2y4BeoVa75/G6m/UJFINf9gHPM3nHSyl/g9Bc
         qmeg==
X-Forwarded-Encrypted: i=1; AL+hErEAFmp+LF8kp/TxR24ZwTFSudqp9Ue2uCIGGUsFqaU9wrUdP7W7PLoqoyzwSmOwEWoaX677Vi4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8468ecedxuHPpDjwPI0d0Se+RcZclKP6JW+F/oHzeobybtI82h
	qympNuahpKG+yeAqVNrt3DtEineHrZi6kwnn4nUWebOZgh8WGtFEHKIdUQrX7nWB7Ad9TOz8jvN
	wNI84LDPQ+9S7Giqe5o2M3OiDoY5KS7E=
X-Gm-Gg: AZFdTZd3QVuUWFZjQ9aQsaarWijQu7xYVd4R3uhk/bAnLzdT+QziIYCtXRwZ6rvsu4n
	dfjR4pH/M5bxCq2GZG7HHFabajW8mfJ7A4fB0WpePtlbeEBMx2UatpjNgiNf1B4Vc0zOd8gMm7n
	dcWxf0tZuwp0EqPkzsN2zRnhlE+vWnXY/5IACVWR/Zl3ogKmzBA7t6bZOGqcjIDLDAOTogLdYKl
	ucDKgE99/qBRQphn5cX2tALAs/bxOsu5lAnU74HVTrYJ3sxFtGFhlZR+3SUL5e+jyx9JbWr/A17
	eBUnc+NwNlVucaOVhqexeUqvAWOJISMmjd/UyoyJ7Pm5IdqD+gpCg0cue+pVp3xiVJo7kLUk1JQ
	aANrUKwdsGvdsIMOBnRjcJk6+jVoxsus/n/PJCLGWmOnnlgwTw1y+ZQCWvmqsK8XE4NAa3w==
X-Received: by 2002:a05:6402:4019:b0:6b1:ca87:c588 with SMTP id
 4fb4d7f45d1cf-6ba37eb9c13mr32371249a12.37.1796193067069; Tue, 01 Dec 2026
 22:31:07 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130031647.45247-1-juanagusnicco@gmail.com>
 <aw5awTuHzLyY-XES@fedora> <aw6j7lz9lxN0t4Er@luna.proxmox.com>
In-Reply-To: <aw6j7lz9lxN0t4Er@luna.proxmox.com>
From: Juan Agustin Niccolini <juanagusnicco@gmail.com>
Date: Wed, 2 Dec 2026 01:30:54 -0500
X-Gm-Features: Aa3M54pgCMDLuNSJEROUyONhi_SXI7PXN2HHoSuwJlbjYRmWobRggv9GPz0zgxI
Message-ID: <CACQ4AchSLwD_k+uHp27kT9bsqkUchkoJhfctDHBsQM9pYQT1tQ@mail.gmail.com>
Subject: Re: [PATCH net] seg6: check segments_left in the pulled SRH to fix an
 out-of-bounds read
To: Gabriel Goller <g.goller@proxmox.com>
Cc: Hangbin Liu <hangbin.liu@linux.dev>, Andrea Mayer <andrea.mayer@uniroma2.it>, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org, 
	Simon Horman <horms@kernel.org>, David Ahern <dsahern@kernel.org>, 
	Julien Massonneau <julien.massonneau@6wind.com>
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 01, 2026 at 11:43:23AM +0100, Gabriel Goller wrote:
> On 01.12.2026 13:27, Hangbin Liu wrote:
> > If the user can write the segments_left field, can it write to other fields?
>
> Yes, but from a quick glance, no other field can make advance_nextseg() read
> past the segment list.

Right. The sender can write to any byte that is still in the fragment,
but the other fields are only trusted after the pull: seg6_get_srh()
pulls the whole SRH into the linear area and then calls
seg6_validate_srh() on that copy. That checks type, hdrlen,
first_segment and the TLVs, and that segments_left <= first_segment + 1.

The only value that passes this validation and that advance_nextseg()
cannot handle is segments_left == 0, and that one was checked only by
ipv6_find_hdr(), before the pull.

> > And we put the check in get_and_validate_srh, what if it changed later
> > and before or after advance_nextseg()?
>
> I don't think it can be changed, because at that point we use the linearized
> copy.

Yes. After seg6_get_srh() returns, srh points into the linear area of
the skb, which is kernel memory that the sender has no mapping of. The
new check and advance_nextseg() both read that copy.

> I'd add a code comment here, otherwise this will be removed again :)

Will do in v2, so that the check does not look redundant with
IP6_FH_F_SKIP_RH. Thanks for the review.

Agustin
