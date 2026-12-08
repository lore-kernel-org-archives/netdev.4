Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796693230;
	b=tRbveqvNVgkonM5WcOtSQHRei05wrSiK2fB/AF3O66Q7r+IQBgKtfL+xxTSVkD5oBqmd
	 yTGo2GPEpCO74wZoMWuDmUS0pd4okoePFcHTFcl2zRdaE0qVM4Z7Lwr7uDGehFjVALbWZ
	 7uBe3LN5FXASSTxEh/oqgLHZICpNtvHiSvLYbokp5dpn/u7gL6jH7kprS+htuJPDXf58m
	 yEmNsdu4Z2BcADErdOT9Iadpzja1ZOyDRmUf6TGfb8KrqCgIJF0RFKPDtY/CximQ9T2YQ
	 EpN+FKDpC/NGe+GcjBZ/PWEO1wYuWXGN5j76GkgHJiJR8q/U+8K9E9PDwGO83M0+XBA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796693230;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=VyH/3fxVK/74HtabAWzA2SF7LmcUN7K4Egl7bqsnmeI=;
	b=pFGPRbZdCCprkyJWbR5wDlxrWeGxWPEOLDZJqIEgwzuE/qQpoDvolmzGLcFwP9o2XZjF
	 gFS1yfTJbFYhovFW9KsIVx8TxdhhwxHPOSm4lhgwOT3LK17sV83dee/lk8FKyG5BjU8L6
	 4e82ELxX8a5f+7s4Ganvm4wuU9VbSjayfDmxwRjafub8Cp2ZlBJeLkKTQhhYZg6xwrbUj
	 6A0zVijURRC7+Lgp59kbBhA8APPmdYhdgAuyXXPQV82cFsG3Q/7tLwJpWTcKxRN1ZAJf5
	 I4cJS0uOaK+yhb/QRGB71uboXpqq2AEis5aGfgmT7gju7kGYEjee12PG/g42B9HZcwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XCaBz5vl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36480606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 01:27:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36480606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XCaBz5vl
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8e18dfa8957so1496382b3a.3
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 17:27:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796693229; cv=none;
        d=google.com; s=arc-20260327;
        b=E2G/htjno93z6iRGyc3O5BZXFtkehzo7ZJMRC5IlL/x86Fe1gxPUD4olXPigcuDc4l
         8BkrzAUKtNGASXsZywQNgfT1g6m9VsDz6yNxcE0pW8RUSpuiQ86W2LQI1Vap8gnGN4bG
         qRPQyrbzMlbn5utxtymYFHhHXcAiTcVKFwRkbOSKKeyJjRQ3l/OaHs1ZmsJ23NFtqwae
         2LzcL/DpavxBXxiHQFzLU+10MM579q0UD66QsPzsxp2UaMYx2fEfiaatgtzI6fv1qsVH
         lvSTOM9Do5Fxb7dSNQyEzq5SpIZTEI9x1KJER4DZzBKr1cDimCFEhPQ4XeJ+HZJmzAOH
         RHaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=VyH/3fxVK/74HtabAWzA2SF7LmcUN7K4Egl7bqsnmeI=;
        fh=f0/0k4pTU9rMFcpVL6ZlzkbYUt+xeM8XFyAxBBlHoPE=;
        b=VY0RGomYKB1rnOBYl3Ed8O8dIajLaPoQAS7YTDAUfMXa2+zlfcW8C/VlCQj+GBeIAJ
         8L3qz7+gVmKzl/zA7Ugd+7F2bSZyLFy00DWsyP05bMPl7pAbNvzsT+qx4RNraWDTx7Zh
         yrwjb5iWVWT4MG1Td16lWIaM0/54YmpTnCzd9Vn2HbMIHnPYUVetDZarnnBFgXqxXzuV
         m87cTkJDbXjBgqzafrj0LIOtOidvfHCcIUi+vPk0n6vwrT2lzC6/Nm5vQKuIgBdVf1aK
         b22YfjoGlCx5GkQDa8409jfA3gVvxyNubGCgNTcQexuGhjNAKyvsOxkcoLtwCnGT/qVr
         Z3mw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796693229; x=1797298029; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VyH/3fxVK/74HtabAWzA2SF7LmcUN7K4Egl7bqsnmeI=;
        b=XCaBz5vlAG1B3aSjSi9moauDqGz5+kBGIDPep/SssjC7epc35I79bsIN8S34IFxB16
         mkLruiS87IXEb1fQ7nK5hgovbkhZq5yq9ZQJbFuS5DgteC1IeH8Fuwml2lOKZYbh13jn
         hQQvjshp5/qcxT3UyMpP86NHerDFLBdf+3OGFiAN2gX3ivRAs71B/OUhZ3tjNznY8JmV
         SdOb3BcegATJEHUNK/rCYCgJj1D5owdPn82y7HJifxFpX80MmoaGGcdn8y1UvU06IMIc
         WumwANsqeFVcY//wNrXzWLOMkWvqQ4eqxe7UPBlbCqHrN76bH5+II9saEkSA34h8wU1f
         cTKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796693229; x=1797298029;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VyH/3fxVK/74HtabAWzA2SF7LmcUN7K4Egl7bqsnmeI=;
        b=HrmbRJEj7LSRlnTMxniA6bOdoofAMlRgStr4Jus7uyF4hRfoo5n59hAwemD4OVqpAI
         CDFejEqVEnoh1FcUmT/kEnjDA4fbGGmGqw+y7YImFonZR7wKb3Q2r6sI+zrI7oC8H1rb
         wHedrYK0zlPKLH67V1TNLYnDWAhuMcSNQemUFp/Lid1UfvOUAUo3zSaImIvWQTKIjQuq
         csO5w1i2vo9fDnWwhbkhBsDbDYqbOOHQVQKcUWR/tFb6SIUiZG/DXqiyny689WuxZxLF
         8eym+S0v5riqn88+IgIDqXUKqOD+N/GDkuTNVwcOL4gb8YpXz3NUpujiL8lLZAN4qfcx
         QpoA==
X-Forwarded-Encrypted: i=1; AL+hErFy5xf7YUqauuFubHX0Bp94n/Ot6v6INfZ6aMMzX6k+9/UrIZltsVZtOCuX+WYoDy1Al09YcnY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9KnzQSV++M6S5Q59qTsPF3oncz2wNBPcJXT7KKbI2X5DIJAH4k
	12zkBMIRFMUpBfqGoX5X7u5T3YU36jhDQBISKPhGyhM+65/Q0/N9oB8MBcPE2lznYJKkCm1xVGs
	nyPbWGKGL6+GjifBhneymFRGe2OB3ogY=
X-Gm-Gg: AZFdTZdeCNtcQuNByi/hDFXpEifmcl7OcOJ1oneL3xiY0fRmwUkpRV1Ks8LLT41r0mW
	ZJLDxaGyj2ywaA+dO/PsS1LrcjR1CmEC8glXwlRpUfwKmA00n/7uyN8VaaDOVVjRgUxRS+bqmoj
	IXR248Q9Tc7UmPw8X+SgCChvvF0I0aza2mn9uXq5GwwsnxekpvGV5Jvbceg0eprmPuKwVICQn26
	N80XSJPPZkk0u9DE6tWdXPVMkfBjEDD10MhT7xG0BuMu/HPDMBZ2EvzaZv/UK4FsKpxM1Q0xuSB
	5f5gq0t5omKE7yN3SNoEE5DboSb8LGhjvC6uj/H50BIIp818WjAcqNtya4RPDDBfEVGmhYS3y8t
	zTmIQglXrOF/FcC1CfIiTZuqVe6PGKLn4RIJj3HjfQZKWbA==
X-Received: by 2002:a05:6a00:4f86:b0:8e1:e0f2:4f7a with SMTP id
 d2e1a72fcca58-8e1e0f252b1mr4355999b3a.35.1796693229402; Mon, 07 Dec 2026
 17:27:09 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207022418.3759355-1-weir@nebusec.ai> <179661048552.3307.1204818846708518060@kernel.org>
In-Reply-To: <179661048552.3307.1204818846708518060@kernel.org>
From: =?UTF-8?B?5b6Q6JO86JCn?= <rakukuip@gmail.com>
Date: Tue, 8 Dec 2026 09:26:56 +0800
X-Gm-Features: Aa3M54rE_wXFp5XulJUuyZFu5Rluf0Phyc7_mhe05wQ1wMD2eoXqBvqDP38jb90
Message-ID: <CANZytUymQtTvWG8ieB_C8Tra972ZWorcMmXDMMR-2kuvutFwpA@mail.gmail.com>
Subject: Re: [PATCH net v2] net: erspan: avoid out-of-bounds reads on short
 non-IP frames
To: netdev-bot+sinfo@kernel.org
Cc: Ren Wei <weir@nebusec.ai>, netdev@vger.kernel.org, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
	horms@kernel.org, dsahern@kernel.org, idosch@nvidia.com, u9012063@gmail.com, 
	mvohra@vmware.com, matthias.may@westermo.com, vega@nebusec.ai, 
	sashiko-bot@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

Thanks for the checklist prompt. Yes, this issue was triggered and
reproduced at runtime rather than being purely theoretical.

1. Why there is no KASAN/panic stack trace, and the observed symptoms:

Small reads past skb->tail stay within the linear tailroom (between
skb->tail and skb->end, before skb_shared_info) of the same kmalloc
object allocated for skb->head. Even with CONFIG_KASAN=y and
CONFIG_UBSAN=y enabled, KASAN does not emit a slab-out-of-bounds
report and dmesg remains silent. Instead, the runtime symptom is silent
disclosure of uninitialized / poisoned skb tailroom bytes into
transmitted headers from an unprivileged user namespace (unshare -Urn)
using AF_PACKET SOCK_RAW frames.

Reproducing on an unpatched baseline kernel (734bef548a96) in QEMU/KVM
booted with slub_debug=P (0x6b poison byte, 107 decimal) produces the
following wire-level disclosure on the peer veth:

- 14-byte truncated ETH_P_8021Q frames (MAC + 0x8100):
  * erspan v1/v2 (`tos inherit ttl inherit`):
      erspan(vlan=0xb6b, cos=3, en=3)   [v1]
      erspan(vlan=0xb6b, cos=3, en=1)   [v2]
    (`0x6b6b & 0x0fff == 0xb6b` leaked into VLAN; `0x6b >> 5 == 3` into COS)
  * ip6erspan v1/v2 (`tc inherit hoplimit 0`):
      erspan(vlan=0xb6b, cos=5, en=3)   [v1]
      erspan(vlan=0xb6b, cos=5, en=1)   [v2]
    (`vlan=0xb6b`, and IPv6 traffic class sampled from `0x6b6b` ->
`0xb6 >> 5 == 5`)

- 14-byte non-IP (0x88b5) and 18-byte VLAN frames (0x8100 + 0x0123 +
  0x88b5/0x0800/0x86dd):
  * erspan v1/v2 emit cos=3 (`0x6b >> 5`) and ip6erspan v1/v2 emit cos=5
    (`0xb6 >> 5`).

- 18-byte truncated VLAN+IPv4/IPv6 frames on gretap / ip6gretap:
  * gretap (tos inherit ttl inherit):
      0x8100 + 0x0800 -> outer_tos=0x6a, outer_ttl=107 (0x6b)
      0x8100 + 0x86dd -> outer_tos=0xb6, outer_ttl=107 (0x6b)
  * ip6gretap (tc inherit hoplimit 0):
      0x8100 + 0x0800 -> outer_tc=0x6b, outer_hop=107 (0x6b)
      0x8100 + 0x86dd -> outer_tc=0xb6, outer_hop=107 (0x6b)

Under KMSAN, these same unbounded header reads also trigger runtime
"KMSAN: uninit-value in erspan_build_header" / ip6_gre reports (as
tracked by syzbot+9e27778c0edc62cb97d8@syzkaller.appspotmail.com and
syzbot+6023ea32e206eef7920a@syzkaller.appspotmail.com).

2. Observed behavior with this v2 patch applied (same QEMU/slub_debug=P
   setup, unshare -Urn):

- Truncated 14/16/18-byte IPv4/IPv6/VLAN frames on erspan (v1/v2),
  ip6erspan (v1/v2), gretap, and ip6gretap are dropped on entry; short
  non-IP frames transmit with clean zeroed COS/outer TOS and default TTL/hop
  limit (0x6b leakage is eliminated across all 76 test cases).
- Normal and valid VLAN-tagged IPv4/IPv6 DSCP/COS/TTL/hop-limit
  inheritance, WireGuard RX ECN CE propagation (outer 0x03 -> inner
  0x03), and ip6_gre_headroom.sh / gre_ipv6_lladdr.sh selftests all pass
  with clean dmesg.

Regards,
Ren Wei / Luxiao Xu
