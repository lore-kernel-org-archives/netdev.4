Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797055611;
	b=xwzw/VwyYRhOCI+OqN6I3Ve2d3GTHB11ZqMKQrNkl+7CcSp5TvYK1I6joKR2L38qgM10
	 Qu9tKAp/7X6pfrShaIvSr9u3LXGc0I6adfFG6qa68qw6AarQ++Xj/y37wSWZdPosHPYHb
	 SibmYtPgb9FTqSYzon/W3SKAMZ/n/G7Acp5lAOiOdQX21jMrfjXKRauOK5C9sZp5Kq8AA
	 6C/gG+GFrKhFd6tqO6Ztr3UFFDLqmmSI2M4fZa+lu+KAX3LZZmfUgw1npCMli3raRtTb9
	 MaxOprWKqRlnhb5wcfVauqNe6NRB+KprOdQd7HlvR7tfV37M1b/8wTHM6V5N90MRFiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797055611;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=rahzy9YXRHK9mfRER+8MtCDcdoC+B1874jpJWtJSE8Q=;
	b=L+X6QsZ7wVV04OrHYNRLvaynYcLwjWtBNGVEaEJPNAUh0Y70sMvX8Wz80R/EvhVJE/gV
	 Edjg+VLgjhk9ZBvKZIRjXmmbKNRx9VITeGvvxWdSlVE6qBcSLPhebZ5qWebcdxd+JSkcT
	 DL/JHcpDRJyfZIRBS9jTWfpAoiFGUgZ6TDVdxqhbmtNGGXfeeXgwZRCA/llv0XSzUDQP2
	 9/QEAIPLFzXBHU6ceAepkXuLu/POHjNOdCRBztcmMrzGtJYfZYbL0vVgpUonmmkkgsUxQ
	 MViK0apMkpgirqdNq2wy/o53q6U8g9zzJbrhIUpzdlevOFyN05A0xe7v+di/KbGOU6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=dv9YFIJk;
	arc=none smtp.remote-ip=79.135.106.102
Received: from mail-106102.protonmail.ch (mail-106102.protonmail.ch [79.135.106.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAE5C606A31A
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 06:06:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAE5C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=dv9YFIJk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797055608; x=1797314808;
	bh=rahzy9YXRHK9mfRER+8MtCDcdoC+B1874jpJWtJSE8Q=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=dv9YFIJkRFJGbTrvbYpfTgy7Fmobb89yk8Yf/7BRxbSA8hhdgJJDPJOtTfm4CVViR
	 xstZt1uaFPo2t7I1hfskfJvNDU2XvIuAaTjRGQEKULLDm0aqnJ7uuuqOriMNP0xrFj
	 sggNEH/drEIwBs7f/Waj4nO7AA2cuibUnKKLJl0FRGYhnbSw1015JrzFRcu0bpcLI2
	 Pw22Tyc+8bTF3MQgfbf9/vcgbUQDlArjQLwJSKPJ7GfvL7s3W5Vu9mtSRUgJiJ21Nh
	 GesY7v6P6cgF9uwZInZ+hcB2qX3yYSqxd6OMmpStButjfitfPv0bhAQJRPJ3nMaeHl
	 xfNhrkoR2CCRQ==
Date: Sat, 12 Dec 2026 06:06:42 +0000
To: netdev-bot+sinfo@kernel.org
From: faycalbaklouti <uugzozefng@proton.me>
Cc: Wei Liu <wei.liu@kernel.org>, Paul Durrant <paul@xen.org>, Juergen Gross <jgross@suse.com>, xen-devel@lists.xenproject.org, netdev@vger.kernel.org
Subject: Re: [RFC PATCH 1/2] xen-netback: bound frontend xdp-headroom and snapshot per-SKB RX headroom
Message-ID: <179705559329.2698305.13793904024539925263@proton.me>
In-Reply-To: <179705541671.3307.6318156072338782197@kernel.org>
References: <179702565712.2219494.5777281738138446436@proton.me> <179705541671.3307.6318156072338782197@kernel.org>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: 5d5971b63ce33c321516cb521be362c16b038b3e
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

Adding the missing discovery and testing details for this 2-patch RFC serie=
s:

- How it was discovered: found by AI-assisted code audit and manual
  inspection of drivers/net/xen-netback/.

- Trigger / testing status: these two patches were not triggered on a
  live booted Xen host/guest kernel. The underlying logic defects
  (unbounded/racy frontend xdp-headroom in rx.c/xenbus.c and Toeplitz
  hash cache/reset handling in hash.c/interface.c) were reproduced in a
  userspace ASan/UBSan test harness, and the patches were compile-tested
  against Linux 7.3.7 with:
  make M=3Ddrivers/net/xen-netback/ KCFLAGS=3D"-Werror" xen-netback.o

Note also that these were sent as anonymous RFC patches without
Signed-off-by (I contribute anonymously and the kernel DCO requires a
known identity); if they look useful, please feel free to adopt them
under your own name.

Thanks,
faycalbaklouti

