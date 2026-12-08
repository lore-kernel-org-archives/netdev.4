Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796732668;
	b=VrTBxlCS7VhWwe14ldfMD0Bg8Exam4cawEhXLDyRbOobZIYlkDcE+iQMX3d4OEvKiwC7
	 mS+qB7VJSwBsBry4syJRtXZwuLS3jvqDVn8cv7Sej9lEOCjPgisBnJtuwop3KRu7eVdNq
	 82JNgN7basRpP/H/5TfjiNsUXcSizXbbL3G/SA2222R4PAzKieT39xtDzlxhfg3ImatoA
	 KG/6ALhWwq0MEKTz92u2R2AlzN+vEf1s7Ud24FTMTNj5VLXMhvTTEkTLQZFiSIrZIGERM
	 fc93lgTdTKqf70FAiQInGusbjBdssbvplneK5jXl3pIutLkos8t605toYxL5EOIcpAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732668;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=TksrcdPaQzCYdYagZwNFcljJIBv2S8sRBEQpPIvmL6g=;
	b=3vsQIc8aSy4Os1OQBDERuyXcYBF6hJlpHYbQZiy9HYU/vQkbq6Uk+IqpXZgvPhA8Sexn
	 kqna3A1GCg0jdm7YE6msgygiwQWz0/j5wOZERIsjRsznFjug6LCU7mfg+ePs+kz191sRZ
	 Vf9I3G78bwbzS7+K0eoPlguWUmxdiIEmIeh/P+siqAa0yl/+Ok+5Hc0KL3z7taShwMrRi
	 4UqnFzrizXjFxm4EQg/tiz1ZtYJosv/0tuNMFh/UweavBDQUrAtDHCJ14kLhfLlYBsE/Z
	 JTAgSwyCB27trJn7+mKXjBEyTGpk+8rj7xbawyYRO2XkXijWkZuEnYhyQZLdAjm9+6A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="HfvSr/Go";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8318F606A335
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 12:24:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8318F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HfvSr/Go
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5d5f9938cso5238924c88.1
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 04:24:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796732667; cv=none;
        d=google.com; s=arc-20260327;
        b=nxgLCLpVNU107WUL1qe8cUf0CBnUvzzlD6lBDegoxtN7z3B2OLaoH/7eUrYQPUwGxT
         Jbtb8SjQVaz2Y3IaDKbXzDxa9PNd7AiLG09r4ZVD4FUixQmadAcdwiN+3pHM92E0ODgf
         EApEgiuSjBqQ+ZyTq+VDvh8Nx63g2qrFvU/zD5rzJUE6PoSDYMguy+Nal7j3NXURBW3D
         f3Hy2wKQi/VQ79GDgMSsZEg3AGvV3gmJUOnnEVFMFlv4T5PkA1SZ4MKgsv4LvO3iDSGV
         t58RBRdxwGEFoMEo2v5rwDEDLfl9uBvHiPz4XwUBoxUhALp1bVjfK90Y9dAbkj2Bh/fc
         /igw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TksrcdPaQzCYdYagZwNFcljJIBv2S8sRBEQpPIvmL6g=;
        fh=rkvd6PCGGCmJo/1IOjGHXMuks26K05ckVWtV+w2p9bQ=;
        b=mrxa1YZN1peiDmblbV2TF/oWjvyvfrQccGtYHRcgcFn8mmBSWRzqd+eE1KLmiOjPGw
         YGAMOdI885BqEkPm8+tHPVsEgpdra3bxSahb3/TcS5QrjaCsmqDHYB4r/y7qY4nw8t9w
         HeYI6fKVIoBXAxVPbUPkFHHZoH1QR0EobwFSs3i2EMQTIMi8tx4cmR6qBb5Bi132IkJc
         ZfKGxUEtVAgU2RsnSmo4RfM1Y0aK4fmmtsgB3bqDzcm9f8qWtZM1m4bKgi9BU+ueS1Hn
         g5QkhuoZ0/nHKwZaSSn93J55+qtFoOCy4jK/nJ5DblK9Gt8RZgFWGM10HEDN17jcsrNg
         OoYA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796732667; x=1797337467; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TksrcdPaQzCYdYagZwNFcljJIBv2S8sRBEQpPIvmL6g=;
        b=HfvSr/Go6Y+MDUsbtlf4bU4vWy+N4PXELPFrfF4xQxZnYjiDjybSjDvefpRgXSx7JC
         v7KSUmP/EYAdbzla34F47rawJcCWvmYQfm/YVWb0lVubjWQN+XEjkshcMe+2yC9YqJdI
         qceNnPHiVsbdUMA0kya+cqm7UBl6K/uocP/H7oimas6qV0Ojt4RZZRX/6x8L2B0y78Q6
         crSN1IFJhF+S7c7HRnpH+Qy4t0PNfOjZBKb0AUe48rZelAJUG94W7aoOX8VwdRMz/vjA
         hWXiRkWDq47jPUfOapBDkdUo1NzeynOAgNqeAOPRneOUCS/HKTd+19geOd5FpZBS0P10
         mUOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796732667; x=1797337467;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TksrcdPaQzCYdYagZwNFcljJIBv2S8sRBEQpPIvmL6g=;
        b=IoKVjPEWIln4e2ZTM+lKV1imOEvkLAPJmZqOY79LxrGlC1UT73Yt+/DKu+bq7Bm94N
         fhcYHDbOO/NzDOIJnDCduJvxt3ToQ5NsdaWfH/v4JGW632GU6/TJj1hEb9Vnn+8It3wA
         6sr/hFkAaE8oF8rkPnbwTPEC+TQnwf3bo3cf7cGp2lOMcUyisTQMyedUKQIzSAZecSsc
         Mi3G+enSfeISq3MN92utS6dIUXc78ZmUYlxIgAsl0r0jg0MDERTjS2sRbfOvEwrScZlf
         Xoc6niy6TAnokoOoSBY0Qb1JZAqFnJCGutzKQSOvl7S+nvwO15JN4WYUOE/B+V7pC36O
         L5dg==
X-Gm-Message-State: APuU4Z+xk2e/cBYSdPaZgQDrCzjCO5qg86gd2k53G5FJgDSbzdgShr9K
	vnfMsTDkNhDA4EgC82xeGnMxGsrQHjwb2qcAY2zyCGRDG1kwNOwHci/pfT1BIThYH8xKgS35cE4
	FMUdVdtuwxhzGL7mmz4NARPmdoq83zm66WhIIZVkZ
X-Gm-Gg: AZFdTZeg1vj63FRIVI4AbDRjSg3Plif+sF7JH8BhP8zP9dRl0gqadYue+elCjMNUNOI
	FNRUFKP9qufUItjry4/8nVMCmiZsDTh6SU6Nuosijv3VBxzRy00JmSX58t3D2MJDNOIqTm4phsI
	tVNylcmIB8I8hs1Vlb/KFoGQbYw/DlCnd3BYc8N5vPuoV/bJ6mJMScsHhmMZ99SDMMREZSkFbUn
	sSQSloRyQpdK/CodlsNKl6ZWvu3EZ34y7hHTJAEsPs4jATERW0VO8Wf0cPm7/99PFbkTzxrDg6w
	hlROL/q8lpMj3Sp7C83dj3fiI+spGZMEeTxVVpPkUIr8PMc241V/T3MjlzNLV48fIAzF1KwbVma
	xtwLyuCcoHdExTyPHo5cHVIlCizgUaL0X1E2MjO04Qr7qsnEnqQf95dxh69L0v/ZAGORnKH4bED
	0y38qtAdQ8jqx/ANaPHALsJNvnYmMfPIDYkDB+5Op1UEejDDbcf0Iygvz+lFAmErs994GH6Q==
X-Received: by 2002:a05:7022:b1dd:20b0:1b5:d170:5d3a with SMTP id
 a92af1059eb24-1b5d70641b7mr12791170c88.3.1796732666786; Tue, 08 Dec 2026
 04:24:26 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207215739.3458898-1-tavip@google.com> <20261207215739.3458898-3-tavip@google.com>
In-Reply-To: <20261207215739.3458898-3-tavip@google.com>
From: Kuniyuki Iwashima <kuniyu@google.com>
Date: Tue, 8 Dec 2026 04:24:14 -0800
X-Gm-Features: Aa3M54rYWo-zxrYSs6Za7oUOuwrNNLEXbFyFoEDK7w3MDpVy0O6P3YAJVLXIhLc
Message-ID: <CAAVpQUBnestedE4KAg+PYTxvTGU_d+Fct6cyxQBu8jjmNXTMPA@mail.gmail.com>
Subject: Re: [PATCH net v2 2/3] tcp: set exact recv_skip_hint on mid-frag in tcp_zerocopy_receive()
To: Octavian Purdila <tavip@google.com>
Cc: netdev@vger.kernel.org, Eric Dumazet <edumazet@kernel.org>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Neal Cardwell <ncardwell@google.com>, 
	Simon Horman <horms@kernel.org>, Arjun Roy <arjunroy@google.com>, 
	Soheil Hassas Yeganeh <soheil@google.com>, Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 1:57=E2=80=AFPM Octavian Purdila <tavip@google.com> =
wrote:
>
> In tcp_zerocopy_receive(), when copied_seq lands in the middle of a page
> frag (offset_frag !=3D 0), the loop breaks with zc->recv_skip_hint still
> set to skb->len - offset, the entire remaining length of the skb.
>
> For multi-frag skbs (such as GRO or BIG TCP skbs), this overstates the
> number of unmappable bytes: after skipping only the remainder of the
> current frag (and any subsequent unmappable frags), the remaining full
> page frags in the same skb are mappable. Returning skb->len - offset
> causes callers to read() the whole skb instead of realigning to the next
> mappable frag, and causes tcp_zc_handle_leftover() to over-copy past the
> frag boundary when copybuf_len exceeds the remaining bytes of the frag.
>
> When offset_frag is non-zero, compute the remaining bytes in the current
> frag and scan subsequent frags with find_next_mappable_frag() directly so
> zc->recv_skip_hint covers only the bytes up to the next mappable frag,
> avoiding a redundant skb_advance_to_frag() walk.
>
> Discovered by code inspection while investigating low TCP receive
> zerocopy rates with BIG TCP and copybuf enabled. Reproduced on an
> unmodified kernel with the new tcp_zerocopy_receive selftest added in
> this series, and tested against it and tcp_mmap.
>
> Fixes: 05255b823a61 ("tcp: add TCP_ZEROCOPY_RECEIVE support for zerocopy =
receive")
> Suggested-by: Kuniyuki Iwashima <kuniyu@google.com>
> Signed-off-by: Octavian Purdila <tavip@google.com>

Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>

Thanks !
