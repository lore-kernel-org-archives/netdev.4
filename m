Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798312450;
	b=YgmPunm/65aR2n2F50+grkiUOPYU3cvWQO9Bxr9rTDm0ypZe9mw/Nkbdy6jZAyPu8N6O
	 C2Q02YPBW6SfdG2zRS3yG9rxtlAKWpuy/U4Mryuz1bLvzRUgbtPUGphGyDRjKVNpflGzk
	 qF4MFz03CZVeFGzQixyTjA8MIZ5IBgRkLRGz0leE2yRCrF38sqFvzgAk8xtZXiq4Ho7lA
	 4JpOl1CMDbvklrLBfQi27Cm6rsaVNJ2iZxCxeq1Qd09XmjqKY7TqUpadXQqGa7P3vwdXc
	 ICG97557EctBzFTMgDSHBEZnUsQeBr6wxmnGY1CZaRF4syzgDa+GQapPue3kJIucRNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798312450;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pKq0weN2bbGD2tsHdA6uu29ZxbeEwezZ+muUSJ5Y+OI=;
	b=wTmXG7GiFJfq+D20NeNrA4P90QwcwBBopEGap3kc4pr2R+hjg15tkBahiYF0rRYN5bNz
	 ZEWTFNZaUZsILjJWdd4QPcB5KmlSiElgc/LTefwUVouymhmJm4fEN1muuvn/paC7/TPc8
	 PJpgS6/+XVPEINDQSJYKiPwTzgOvEuSWVyTmNDB601sI5k9FqYkoJGSEowlB3JMrHSZ1G
	 CqBcELGRl7/i4shwy4lPyd/QHPJlxf5qiBA+yJJSR5RwieHRn+wEDA3f9u9+yiP1GIhdQ
	 piWDB7rQPJw7Ai6TsBoHhDjwagwCYWzBvBqdRcei2Kgh7kttgsF1jjOP7lag69HORtQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=VjWdWID3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A581606A31F
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 19:14:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A581606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=VjWdWID3
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-6820c83584cso3516399d50.1
        for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 11:14:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798312449; cv=none;
        d=google.com; s=arc-20260327;
        b=ECb8+Qac08jElbAY86VinWYGMeFsltM7TCWdyyCr1KZnvLW56pYLocA/ly9buWoOGt
         g6w4KeA9tcV+1IZBR4h11HCEB58hj13qSatm7WmotL6AxBQevbFxfgxyV1ROJ/QdQPW1
         xKqjmsbc9Q+J7TSOqqvMFUH+wRQX2w40n6xjby30+/h7c8xjFHBI2j4/NNXCD1Q00jJV
         WwJaylimC4xG+aYKiOcZeRe88WyuEECNU1Lo8MZqArcNmcYbOFAYBYcW3mB0RBlggjdo
         RPkJyYFAufxmuaiFOSnk+e3/5DtYGbJ5FEmauSP5/U87cDTtth80MrSXQIr+Dvy2PukB
         BjJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pKq0weN2bbGD2tsHdA6uu29ZxbeEwezZ+muUSJ5Y+OI=;
        fh=AoADk5DxcdyiXATTIlpQ38xUZ5VDk2tSgwuNsqjjTjw=;
        b=A/+yZEkZ5U64Q7xyolOvH6A2munV3kLYIqcVEgvfwPYDCP0RqAbDuMdgUbPnZHqF1M
         JxEPzfCmFJu2DYb+Rt7rekqxgc6kmiehb6oHy4TUCeJaGA55LD+Ix8cSABWDaU4cqxAm
         uCi9X5TjZgXKTSVrm7guFGg8Rzpg3hGfCj8Pf/laCKmUC2qY+f5h9wC8HcQ5GDEdptHC
         pOId5a7KsMJagns+sVEgErgP55z34jR+jCpDnQMgXiN0dhFNaMRFUc1Eq7LMbxVpdFRT
         4cVZCjvBn1sW0qRnRGTLzTZKMqOSULFAc3BPzDse7/RqEgh5LloUi8q2Lmor4bVKc80O
         X1nQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1798312449; x=1798917249; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pKq0weN2bbGD2tsHdA6uu29ZxbeEwezZ+muUSJ5Y+OI=;
        b=VjWdWID3fQKUwQnJIzMB6kZeMtv+jhfzbEyTGpvNY25PD+fsyBWhWiBWkJ6weEryBz
         HADKh9Z9Cm3cgZIKEQjqMw3qKCAnrYbCRFJo7y0Mp0868gwmZjPFaCqsB9PtkHqT/TsR
         gUoafwpZhEoxwy+9v4JDOqW2UPMYAqIfrPpf0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798312449; x=1798917249;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pKq0weN2bbGD2tsHdA6uu29ZxbeEwezZ+muUSJ5Y+OI=;
        b=qJ39B+7WM0SzfW1n54Dm+aavRu6wJc3odrlAPcIzmxAJAxt7MTe5eDYzlF27nxjWg2
         Jiv+lLSo/WFPro1fQ5UnsTme+lwL98xAVuocGzh5sv1WQ7gt0mZiaY4JBQNUCHX4RztO
         ZBl0EwVsM1XhStRw8+aC+skggb3bd67FgsS7DxXMjsd5wcUOPjJRpi0CBPspHRGuViFs
         NrDb4FEWZInVXUrthql9ro6pFYqgIz//4cJq4L0rvA60CZdr8ay6LV96oua1297SnR7R
         uTe9vfJJ/jdrgoj0y8KaYBCqEtw5H30G79jpBTZpEPaCGeW5yqQRZLvV561ZsiuN/I4T
         Ufbg==
X-Forwarded-Encrypted: i=1; AL+hErEzeGSWhS4VxW/VeOGRTC0ssNb63R2cfg42ptjhB0syOWsqkQNhgbEi5A+TMVJBe+N0OoMqfxk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEFqUUsPoaLV7nLS1LjGIrctvCwmknC+oic4w3V7hg+yhk3bK6T
	6H7LgT6rYvXaJLw0NkCwfO44nZqLaR+K++IAsCsso3nl9XgNzBM9WDcnyAv606fJDffbT1AmbCr
	Po6vN76pmJDV9ko2Zl3fTx97Lcn5b5xWCZ4OJ8Svo
X-Gm-Gg: AZFdTZd5LzPPXAhusFZ2YAX0sfl9ipUFGyekglX/LiqicQl2rq0pZro5jLCeldAbbGE
	IR+Ba4ZIgSZiMq5jyxgTb5yu04riH32f4/AX+m0xiMoMEo2OemqzjA/g05J8+9C9uL2DNs5/DWv
	7UePfpqQuzlx7M93s9r/Gp0FJKBhDGVyMK/uRYNXG/iwOsej0RFL/pDDoc+BEq1R1wYtgfw2gCE
	1ZMOi4ixUfWCf55Q/+T3OD5d6ZK0E26o1nVsC5lkcwiR+6p1ycAn7nJEeNcfKP4ig0FmArHweyF
	tllMTtXgBiweg1MQqcb2M0Ta1u6c6SQQirANUxWglX90RNIiYpnwVcos7X05fjIo7Q55G1phtvm
	ipJpDvblrPgc7Wmm57ynMA9z86TAHFqbXwf7M6jX4NLIf3HPVvayiAenijnng43Iqjyxd2gGing
	==
X-Received: by 2002:a05:690e:408c:b0:682:2cd0:7b83 with SMTP id
 956f58d0204a3-6822cd086b4mr2031711d50.133.1798312449174; Sat, 26 Dec 2026
 11:14:09 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <tencent_DFF54D075A84892BDDBEEF67AA16AD4E680A@qq.com> <tencent_A2C759C88A03DCDEEED7A82AAC5E69794E0A@qq.com>
In-Reply-To: <tencent_A2C759C88A03DCDEEED7A82AAC5E69794E0A@qq.com>
From: Victor Nogueira <victor@mojatatu.com>
Date: Sat, 26 Dec 2026 16:13:57 -0300
X-Gm-Features: Aa3M54ocAYdf6EB_eKiYwOrjMeGTsLfQ2vecDrxkm9PrKon8Vu_1NT1WrwW0CB8
Message-ID: <CA+NMeC9OD9XDSc+7p+ipYiVomom-PpJNfseHhOooQr_sbnr7bQ@mail.gmail.com>
Subject: Re: [PATCH net v2 2/2] selftests: tc-testing: add qfq reentrant
 qlen_notify tests
To: pikaball <pikaball@foxmail.com>
Cc: Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	netdev@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Jeremy Jean <Jeremy.Jean@oss.cyber.gouv.fr>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 10:33=E2=80=AFAM pikaball <pikaball@foxmail.com> wr=
ote:
>
> Add two tdc regression tests (7e31 and 7e32) to qfq.json covering
> synchronous reentrant qfq_qlen_notify() triggered when a child qdisc
> (netem delay feeding a zero-limit pfifo) drops its last packet during
> qfq_peek_skb():
>
> - 7e31: one remaining active aggregate (triggers NULL pointer
>   dereference in qfq_dequeue() on unpatched kernels).
> - 7e32: multiple remaining active aggregates (strands an unlinked
>   aggregate and triggers a LIST_POISON2 GPF in qfq_deactivate_agg()
>   when deleting the stranded class's child qdisc on unpatched kernels).
>
> Verified in QEMU (KASAN + CONFIG_DEBUG_NET) with tdc.py: both cases
> reproduce their respective panics before patch 1/2 and pass alongside
> the existing non-scapy qfq.json tests after patch 1/2.
>
> Signed-off-by: pikaball <pikaball@foxmail.com>

Reviewed-by: Victor Nogueira <victor@mojatatu.com>
