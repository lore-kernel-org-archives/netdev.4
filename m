Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796423336;
	b=XnECb86NtI9VvkA1Q/1UMWViHs91LJYLuIZJ8g1jDGlFHmVQg9kBxI9lEDSgF55+/sfk
	 +FVg5qoDgNrdnzMc60nxVo4m3hO4ezG5ho6MG+wjBn64xENAFUcnRAArJ8Ub/CizZzHGD
	 8EEDdI8NbaEfzvQrc9xOJkQ+ToCOkJUKLtJs3Xzex+hAFWxbUp8b1qqRmYWvRfpTBI8mt
	 zeMn93JbuutZiFT0Er13U1MhHugMy54AwEfqO/ze+GuAMfh0gL/96sJr9A5UQ9r2caTTP
	 IpfkZbriBsn+bk3QGr+WzGEflT6Ih2N2qRgkN08DGAl3xsRJw0nPKmekuu5k0f8uqLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796423336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=G0G6e624kT0Mh8QTqP7RbzYyDrWt4qRG2eMA144E5Lg=;
	b=sABtcsF4SozJiGCre9o/hj6kzAxKYMoOG68nwns60xEzjaMEmsPmZsEchSSsZPcaO/sq
	 riInehJE1Ln6Qn8zzJSqPGGf84/Fex1F1U8jl0tb/gZCRY3okgnP7dS8tHg0rerRyBF+B
	 tfTY8CJrWXbu2GFjO1FNqjrQ0UdPpGbKxoE7qNKzuoIXD3mbWe8mTuIYULiLmFsNTFXEi
	 MHpMw+aYkoZ8kEsou9egWBKGkahByJ/vVwCPtnz09GaKQTuybSiZ1vI5NXrUyMAqsePEA
	 EWmcp91leO6Uv7fDhqx0XTBcjRNhLdpQgKcjBNgSqZzVjeUNmwXt7nttDgYDDov+93g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GfcYwwO7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7611B606A334
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 22:28:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7611B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GfcYwwO7
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6ba2bd43dd8so1300a12.1
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 14:28:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796423335; cv=none;
        d=google.com; s=arc-20260327;
        b=e6DgSHuJS+nQTfTBzo1ym5TatIixEH/SlJn2uhJFqlUEk4hIe3LFdKYUrWgUwghU1Q
         lGX0Fr/dGVDM3oB0a/R16NK0J5p5Wip/RMDhmcuP6e+D8DCo/1YROnBU2mvOotxcL7bz
         4GVq8QiSZ1l7VkO9UZpkEkDfCBuxRskk3dEO9REy8GUKDAQrWhNvwj6I+9ROzpggyIZe
         HkDTHrtqaZc3W41pWh52K4cKV0MCHfkrM0Hw9A9EwJpxhSJ4i/juGsEgfIfqZrMY3fmK
         dnRaUaq020ZXFZ77kkShNMARsSOgVwLgEgazqFkaNnx+74AC/WeUcswfI0H99KOCz8h7
         t7uA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=G0G6e624kT0Mh8QTqP7RbzYyDrWt4qRG2eMA144E5Lg=;
        fh=xiAb0BpPtlw5nbO1kfTUyaKKNx59ie45tiZMWK4SZEY=;
        b=ThzfPiDeerRGKDYHX6z3+AF3QVegJ72chMDJQZI0A/oNdfMKz3KKqUyiU7q8q33LAV
         UXLagdtqSTYXAYXMiYancuqyzET1BwGRlSgL3PorBI1JzIMLFUxexQfDC15WeI2uSVbz
         EgSfEOXQIxlieLJbecdy8wRkrOpeM4HJKfjxmuUpgIHY6oVGCltGZOXE7PgWIlIBMyVJ
         jrhtAUlHKCAHkk8o2uDkeZictY3WRC8T4hZXfBsGnkSBK8y3yXRMj6NcAsidExvbzFup
         ZDLbpwlyFp9H39EGxAFtc4ZJpebAbQHq7aU8ecTZVXfjtyo+eGv5d9sEEZSdubufIOSt
         YUOw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796423335; x=1797028135; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=G0G6e624kT0Mh8QTqP7RbzYyDrWt4qRG2eMA144E5Lg=;
        b=GfcYwwO76dsehdjQMaKgiKVEivZlVKDCsvmG7+uH0TeGOK1p/+6pI2/PIKpUQMU48A
         96JB8q95esl13BYy3Z0VbDK19ZG3DcnUQFtcCdBuOKm0VRSPUaXhPKdLkZIpxxmaj0Oa
         8Z2VEvJ2eLS+c9qwKEKzoH2xwVWvc1WxtGTkuG9K2balb6zN3UcDlbo6vXxYT/i8V7U5
         FUITmUX7admTnMJPGRHJSi6hyDQVkiM2XjVUbdewV8SvFBIFhdkbtyGf+aAdLOU5AtIg
         qk1USKzCB2rj90Oua4k2g746LEnv28o/pXPuK7/iPDaDADsiElKp5tBGuTqtblqfoSLH
         EOLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796423335; x=1797028135;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G0G6e624kT0Mh8QTqP7RbzYyDrWt4qRG2eMA144E5Lg=;
        b=UCdQU3Q77u3/mNhPpB4PXi8S8KX9O4mZCDRz/+51d3krlLE1UGl7sFSXEozpRdwjMC
         v/N+eYqmX1z+t3lugMxwm4JMEn9dWqm88UUni/hd0EJ88/LTyw1ixhNQVeh4FbH0twPn
         5fs+ogbiauVaRfPgYirEiCQBir93p4N5peZ0PswzWMYNgdCROYeG1eCaqOHKbcppi32w
         GSutYdadQb+8kj00D/tu5QYOHCv85zstWHqGqCjN/xzXzl6isK7py/OsuOq/YDbTOFFd
         6bsuKpkZRuNl4Wbo+J7gBI218lkcP4OdwyfmzSyUBA96zzy7Q3uAEXip8aOkzwzAyjcV
         RbKw==
X-Gm-Message-State: AB4q+uHPhvdoi0W5aU4pqlAIf1fNhd+tbSJSLevVV4GNgcFk4zNLFEm4
	GB6Geqkvp1imc5fn4OiBE2tjKVwdSiMok+Bqn6lHcq3BpXEGbtXeiqCPVm+B07M+8qGfSpsbMr1
	lGba9Ii1UHokC2ixNf/LNIYW8j2VkWXY4QOCuu916
X-Gm-Gg: AZFdTZc7KpjM+RYbvNoR3lF2HWFQMCv6wWjO8unlu4l29LmEfMXualL7WBz/XNZlmJ/
	uLcbMu5nF1t1EVyioPKeuKF7kQDS6ra7h4JwQCgMk8sBqGHVJnUdXr2xslu7PEg5Gm2b7bZaWhw
	4YokASg1s/MUMViLS9A+aTVkOiegwSMPLlM1QVgf1V0gMfahxJhgp0av8t1I/kut4+IRJKZzINg
	erq6BIc2uQkCOYL9btsf6NAhkATH4RlIBEfNJCT8nbj8cspeF3pgFY2XTAgIZq7rbkIzUfm6rXD
	kXYjArfRrPKuClcQ2cgQQHTZRrOI2NH7qK2KyIj64LGoDyD/dilYAOFoHdB4cAA0861F0klL5/w
	x/mbPeUvMS6PX50UTUMQvu/apPsELAXw1ow8wXQ==
X-Received: by 2002:a05:6402:11cd:b0:6bc:ab23:6ff1 with SMTP id
 4fb4d7f45d1cf-6bce062ce15mr2590a12.9.1796423334473; Fri, 04 Dec 2026 14:28:54
 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796329894.git.tavip@google.com> <62d1a0251d6eef295df7215f274cce53dec2d6e9.1796329894.git.tavip@google.com>
 <CAHS8izMK78wmAiYvsLL4XAamu_UwnyCE=y5+YYDBgHEKSzS6dg@mail.gmail.com>
In-Reply-To: <CAHS8izMK78wmAiYvsLL4XAamu_UwnyCE=y5+YYDBgHEKSzS6dg@mail.gmail.com>
From: Octavian Purdila <tavip@google.com>
Date: Fri, 4 Dec 2026 14:28:42 -0800
X-Gm-Features: Aa3M54pEiemXI_ZobElxMwQqyjnD9i9qtsfELI6fS0HX9w_Bfr5YCY9RKkAYKtQ
Message-ID: <CAGWr4cSNQp0HHWSviVJXgpFjOAu0J-UPSLBpUB=CQkHhN8j7KA@mail.gmail.com>
Subject: Re: [PATCH net 09/10] selftests: drv-net: devmem: test unreadable
 kTLS RX
To: Mina Almasry <almasrymina@google.com>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, Neal Cardwell <ncardwell@google.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
	John Fastabend <john.fastabend@gmail.com>, Jakub Sitnicki <jakub@cloudflare.com>, 
	Jiayuan Chen <jiayuan.chen@linux.dev>, Sabrina Dubroca <sd@queasysnail.net>, 
	Shuah Khan <shuah@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>, Kaiyuan Zhang <kaiyuanz@google.com>, 
	Ilias Apalodimas <ilias.apalodimas@linaro.org>, Jesper Dangaard Brouer <hawk@kernel.org>, 
	Matteo Croce <mcroce@microsoft.com>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Edward Cree <ecree.xilinx@gmail.com>, bpf@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 10:49=E2=80=AFAM Mina Almasry <almasrymina@google.co=
m> wrote:
>
> On Thu, Dec 3, 2026 at 1:09=E2=80=AFPM Octavian Purdila <tavip@google.com=
> wrote:
> >
> > Add an end-to-end devmem.py protocol regression test covering unreadabl=
e
> > net_iov skbs on kTLS TLS_RX decryption, verifying that configuring
> > TLS_RX on a socket with queued unreadable devmem fragments rejects the
> > record cleanly with EFAULT.
> >
> > Bind the devmem RX queue directly from Python rather than via ncdevmem
> > so the test owns the TCP socket and can install TLS_RX while unreadable
> > devmem fragments are already queued.
> >
> > Assisted-by: LLM
> > Signed-off-by: Octavian Purdila <tavip@google.com>
>
> I would drop this. ktLS + unreadable is not an interesting use case
> worthy of a test case in the tree. It's just an LLM-ism to add a test
> for everything it does I think.
>

Fine with me, I'll drop it.

> --
> Thanks,
> Mina
