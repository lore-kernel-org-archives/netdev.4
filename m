Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798493178;
	b=ostCtGaCTF4KmIA9vi88M0zU7O4inCxkPk73MilGZcE5tDrLfCjyESDJylIhdY4iof8j
	 ziP0XUG8VbB4KV2BpM4wzE1kQ8xPTFbdKywPf9HZFkRStvgVH4jjYnOJhMe2g27N1Db3H
	 YgCI5c9W93WW/URfE88wfTNd8/xmq/+oJnmJvsV5cK2fKNdRJXMQK1MMRdfXHp/DczDA/
	 v+L0C9sIO+A6HecEfSNRIcpNxAo2ShPtJk9BhhhWo01j702w8dROeVVIYDDoWrQma2Wut
	 WILzgRz5X25USqfpJO0Qc143sVH2/t4+PkLNOEZtc6Hc4ehHuutl5HvGvpt8PaCqipA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798493178;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=WQCIuTpS70MiH4rzIY+eypUzCty1k1l6br6tFilL7L0=;
	b=tRce49jWw8yp0wORMi2cNVpUsBoluPToufVAEIZgN1RspNxZU6B2r1sXuSmFyZFQ6ofp
	 ebu6xaO7m+xB5zJCaEyS2kHvFOn2XBkyWJa+l/i5r4XJsFWbn2peTOvhfsQWvKasGI30c
	 76JluQFFephHEmRXITNhqS2cjn9vNSiNSgsiSokGI3rdhzzdKQala0rqThFcFWYShFb5k
	 j9H5CqbdPxK07O9TSc0TCw2QMLlQMyUm0b05w7ZahZz/otBe8q5XELMWyfjt3AupR1w7N
	 6N0L2zTsM9OUIiLS3QEtcYhhbErb2o1eLouU/DWp4QMTb3YpRyL+n6QpLyXKE1IUsQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=UaOKc3qK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 407E4606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 21:26:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 407E4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=UaOKc3qK
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6cf0c1da5adso6419744a12.3
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 13:26:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798493176; cv=none;
        d=google.com; s=arc-20260327;
        b=TI2D31lAqMb4LAidU2CBquulibdeG0ou/Gy2hrjRqezYsnsoNqGl9zGo2NRXR4ynbQ
         W5Oy+xay/KY0zxzZ5z+xoKdfctLV9CKrWHgnxUMY7Nwu7QBODFlMssN8S4OvoIDPzUut
         lGlt3NXbKdUO0k3gNEtUrOS/i0mCH5kpw7aLWMfJd83kyM2WKjApvojCrI+Na4ibOah9
         boHxFsP2esdbfLVuZ5iZFwZ3Kg1egmZGEifptEeRGS29pMVFFOMiXOwhnZ+eR21VEUKG
         GJcQqroYQn2medk90Nv5g4ClkWTk5ITcbCbroooy9X6pNWtp0hohQqEm3BwViFCYzTfq
         7TuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WQCIuTpS70MiH4rzIY+eypUzCty1k1l6br6tFilL7L0=;
        fh=lUvUsRhdUT9OwEiDtqjXQSX4WSlz/rJDiAZDgTECZSE=;
        b=PKTmKXZ8bQZHr/LTZvGhBxHKEoQFBu3Spsg4oQKS34QNw4HtVl7ilsWW2ZbT6tpGuw
         mITUALPbvML1F0Xp9BOwy7y+xfpucLJbtyN9G8nKKJofUtMaqt1RFExMhu9oTnTuV/J+
         7i2KQ6nZ6qaNvct4E2C6aafdUU2i58CEM7nzCt461bPNr0ArBN7rAdVIaTZwxveziiqc
         67OjrQi2u1SsS53MnnJnRtW8kf3P5wiVB5H1Xgwa9n8gg/VPObxC3ZHddpftO2KlAyey
         0iC7IOoeF7PymlHYcQv9/ZWe7Dt6RidgtInY6AzFyMRz1rI/a/P2QQz1iDuMdiBA1IkG
         MYjw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1798493176; x=1799097976; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WQCIuTpS70MiH4rzIY+eypUzCty1k1l6br6tFilL7L0=;
        b=UaOKc3qK/SmZlqKgAP1n+80cmj+6RgKjH1bK8AqKgr+GHl0rWG9Kqa7A48gmTlXAlG
         HX10tRFhLprqRtqKzF32Pf+NuJVkwGjvPs7Sm8yaYbYuquTIyAPyTYDKWbvlYTXZz8wN
         szlTkNu0EFxVs8ltzGwE10mAinVt7nbTlKV0w=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798493176; x=1799097976;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WQCIuTpS70MiH4rzIY+eypUzCty1k1l6br6tFilL7L0=;
        b=tvRrxSetUTgZP8x+Ope8d76uM0epQKo1wPwfzgWG8wJ4rujnv8iS/L5YQFRfensT+y
         y8tqoOYNgjU2tbthu19JGXmhN6la4XAWbMHi4dYsvDmW7h5yrLT4mkxXDaudqG2aI3b3
         uVqIJ1W6MtYmDrJeUH9IxWgUvdY1lSwYfvBIlwmgyP9qdbMYqpsKPXjZCyRdTd+67iz/
         Fm1n/5LnrnOCPpL0IOt3oovsgoGSY+eVixZF6gU2UNoVzfCDBCDm11ioY9lIH2MP8sOv
         Xa2boldRubNBOlMhsS2M3eZ1NM8LXBTSnrqZCfeHb4pWmeoXXl+lGuP+Y8Wp9NY3Y2sA
         fjeQ==
X-Forwarded-Encrypted: i=1; AL+hErEbfo8ex231kUo7WR6bIKlfhS71cQfeggrOKZoJDBMkv7Nx2jfLoOUGf/8q8Dc6XlSc8wCfSRo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFm11qUWmW4b4r0fEbNWewidHu5Ym5IY2PM1Y7/ANoZCbvWh/2+
	JIBIxIc4n+QgJn9iciqX0Oc2CQ9iu1tARFVohJweud6MlQkHpvhbkYnjBjidJem6FYZK/x+goqy
	9fpnlmQ0eJQHJ1agyH2sSHh5xCJ+Dt81a5pXePho1
X-Gm-Gg: AZFdTZdNoAe72tQgSTDWNB0vD3KulJzir1kHxVY3awKhrnjK74Z3fBjB9ZmksCXm+Ud
	cpRdyJP/FdkrSy0B681p+4H3Qlpvry5l6UyC00b5DEGEu5C/A/SUjlWauoAoZtar4IO6ifn70rn
	pb9hOXpx6ime+U8GslHmsaEkOrjj0zeFkzXni8vIR3l/BJbAKhnawke2O5g6vkj1SUXJJn11yTX
	lXrHk+HrQM5L46rG5Xg6kAnqehwwMf77TVavLCG+JFMCvjLHyRKyhGLcTb8T9K+y8SXiTfpFWfH
	agb52Em6rM1KGkNlhRsQP1PqY111RDAhjD+kjZDUqQsg474y3mSzXeUwhXoxdR4luXZk6IcHSUW
	hqYN30VpGdjAg/jJ1NuF6zLQkxCAorgG7IYagE5pP6F19rUnEP9TO67Y1T67sjpe7E+ZB+Tws
X-Received: by 2002:a05:6402:3643:b0:6d3:29dc:79e8 with SMTP id
 4fb4d7f45d1cf-6d329dc7b34mr9888468a12.41.1798493176363; Mon, 28 Dec 2026
 13:26:16 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228191049.371949-1-omermetekaya0@gmail.com>
In-Reply-To: <20261228191049.371949-1-omermetekaya0@gmail.com>
From: Victor Nogueira <victor@mojatatu.com>
Date: Mon, 28 Dec 2026 18:26:03 -0300
X-Gm-Features: Aa3M54oxGq2i_Pt4ZcuRQr-MkeJ_QUsk7M3qP48uRvLWziVQdYDcIfkrnjznepc
Message-ID: <CA+NMeC9XvgdGwZnz3xtfHYRXE+Bs=w8D9uT2BucHhfmJ2kcO3Q@mail.gmail.com>
Subject: Re: [PATCH net] net/sched: sfq: serialize the reset with the timer
To: =?UTF-8?Q?=C3=96mer_Mete_Kaya?= <omermetekaya0@gmail.com>
Cc: Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	=?UTF-8?B?VG9rZSBIw7hpbGFuZC1Kw7hyZ2Vuc2Vu?= <toke@redhat.com>, 
	netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 4:13=E2=80=AFPM =C3=96mer Mete Kaya <omermetekaya0@=
gmail.com> wrote:
>
> sfq_reset() can run without the root lock when the qdisc is destroyed,
> while the perturbation timer is only stopped later in sfq_destroy(). Sinc=
e
> commit 47e8dbb6e763 ("net/sched: do not reset queues in graft operations"=
),
> packets can still be queued at that point. sfq_rehash() then moves them
> between the slots while sfq_reset() dequeues them:
>
>   BUG: KASAN: slab-use-after-free in sfq_dequeue
>
> Protect the slots with a private lock.
> Found by the Sashiko. Reproduced with KASAN by widening the race window.
> Fixes: 47e8dbb6e763 ("net/sched: do not reset queues in graft operations"=
)
> Signed-off-by: =C3=96mer Mete Kaya <omermetekaya0@gmail.com>

There is an ongoing thread already addressing this:
https://lore.kernel.org/netdev/SER-QDTR.v1.r0.20261224151213@mojatatu.com/

cheers,
Victor
