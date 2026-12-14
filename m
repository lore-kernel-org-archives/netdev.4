Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797227243;
	b=GuZmkf8xmHX4j4dhpOkiF2QhgjdHCDIodmhKGgMVOPoWRTsv7PWLTHCNhlRatHLOMDfp
	 jeHn1M9JoUJeqerJ9ZKusF9imdfbqJF1Bue3WDmj/NyGWIwapi/0glmC7DUfzVE3f2w1y
	 fw6zJO8OstEMP/dAt+8wMhOE5myU2z8f7QpEn1mvfP8INKYRqyVLXNt33aMlNVZ9+IN/0
	 +SMZd3ygbK2PQHZD6URig9w4rx7AHpHv8tPrT9bDk6G9el1mDBP+FzF5gMaZXyAOL+RF1
	 e6cETYSnzRaPRh/MMeO0GqlwHDEZ9BXhvmJRx7Vm/fwiKwvA9SgBthRTPwxDmh7qwzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797227243;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=PiqUHvC8gssfrECjlQAqq56XninE6WRJs8daSpKzCBg=;
	b=z+1mSmrW+1zzWGwHjeXfGDKaXnZ8NDSisTNGXv56QCQ/MJDcMl7F9dM5Sij4OZON0Eiv
	 584Sq1GxBcVyG7xKjLqRZsWbLYHSt0Gpf8Cf7fcQ542b5mRrb+IPkypxoRwIa+ipf55pM
	 PXz3AwyG37hDK1l+99kdrc/5eYJUST+1ou4Dsa6gb/HCCDEBbeff1qminheqaagXJtjjL
	 H9nnoTOBonJtml0KqTb8UmBtYWw4bYR9lE7dlB6CYnLFCOXN/3E/yOzx7kguKOpF04vW4
	 zc7uEpKHI8b94pS0nn+6LX5Rw7c7mNONgG52d+/KeAbZ75DHZV+eG4bKV18JGMrxtrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jnUAycuW;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93861606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 05:47:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93861606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jnUAycuW
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38692f62b22so5168377eec.0
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 21:47:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797227242; x=1797832042; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PiqUHvC8gssfrECjlQAqq56XninE6WRJs8daSpKzCBg=;
        b=jnUAycuW5li9bzKvV/aMqsljdLA3Vka8tf8KjAIiUcAhzr3NBt+iqKgiCd0qUgdsCz
         bdRTHx942xLbIOKK4AsVPtaKRyR19h/AqWdgvNQlLb9IkxxY1jfJ5OkigngF3Y9/s8UE
         3Hc1uhEm/sTkeyNx0SKlQSH8yFJLWgDibE5as4oilCmCJqXt57jdvZBbklO3mvlkycaj
         ExP3FDGDdpw7xvwtRyEISWLFwZtdCj18wu5tXKuwDZWa3IFOl6mzJGHa0e8NO9KD6FFD
         flosIkYTIZ5NtlFVHaczfGBOA57OhrBnW+8N7srHolMLPjMCninojWieA/viu6J+XI6K
         rdBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797227242; x=1797832042;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PiqUHvC8gssfrECjlQAqq56XninE6WRJs8daSpKzCBg=;
        b=bYaF4KrpNA9nVmMIBpTF3CabIiUy+rOmuEvBE+NHiTdhi2dzy/XjMC49CrbG1r9xGR
         3U856z1pElT1anrwdpdckVNC4WPkd7Bh6oyWw+tJ9jRuUD1pTwGTewaCWVn7zPTX+w24
         MJ1KxuRmtp4iwaRQlCedqPnxph6F5CKQ+cZSDQmckL5EIEHB4059HFkymS7L02MORAP9
         j8hJeTCmC4+NI2fIfeUKfC/DebTrLJaCdW0KSB+yHUhLeIxW2VOYYhNF/whkrVjviR6A
         6ZW4zEIHGn7+SpYp4XBIXI5orsYqvEskxCY7fWpraZgiJSneNIoWuAOZWXvJWCvcx6UU
         BlRQ==
X-Gm-Message-State: AB4q+uHR8O5U7bVhww+69ELyx1a3/2A3/qj4IYhX0eUJycdkiO+YHNeB
	g+xva/06QIOE01By12nOaA8P8dIuCan+TwtvLkVIQLWTA4322X/InfxTta/9kcssyT0=
X-Gm-Gg: AZFdTZeV47OdL19kxIe/2AV0ZmIsvaH3aIscpoGwEwu+Sf6M1FXN0VhRE2QRUXE9l/9
	er46VBbXXNBBmBCee3RuOawPQFYNo62/xWMOwgpMO96WzelBhmZGZIvH2aNZskHT48IaGUuAj43
	92vMBK3ckVkUSir49jRWmIgH5tDtKiY6Ge3kQ3LiCAY4L8RERrb/1yPsfBUThGjuRDs4GHdCkQD
	aS/jQqibzfled7jyVHLhoth+tLRWgykOFm0L5L+IYez6CVevMCJ9MdoZCyMUB3VN5biKPCAkLH0
	j7qlMVmJ59sWJuu5yAqT7nP7Wd4LHeqooiwuzqd+R+hKhzcZtaxhjlSG6UA9EdaQqnA25ivAwNZ
	uE+z0JtZta0YNM1puvNuZyM4qLau7wg55ys4MiBz7+4xrpk50G1JB+hEsT5rHGpipl1cYuRGITQ
	gJAw9r+gd15rd8YkCaTcuYqLpvmFkWAtrHScGPC1Olp1uKC0RaOrRLtAmb+OvNMh0QuiGBR0eq3
	KlAoDcY43/g3DtMCJSBbMxcfa4Z4bfYOvNFVePhAXQzN+Gaq3LuQGiWphF6fYV5zceRUVwEVMF0
	dfC/uBnC0V8xxb8NW3nWlQm9CQI/OFfxTxwHsK/V9qvXWKYaFxyi9b2EZQyyCLjnALc30k0=
X-Received: by 2002:a05:7300:231c:b0:380:d1bd:ed2c with SMTP id 5a478bee46e88-389f63aaa1amr7923395eec.27.1797227241490;
        Sun, 13 Dec 2026 21:47:21 -0800 (PST)
Received: from reply-sashiko.eml ([2a0b:f301:421:223a:bd34:6c2b:9c7b:8fdc])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76d7677sm41981900eec.18.2026.12.13.21.47.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 21:47:21 -0800 (PST)
From: Yuqi Xu <xuyuqiabc@gmail.com>
To: netdev@vger.kernel.org
Cc: dev@openvswitch.org, Aaron Conole <aconole@ovn.org>,
 Eelco Chaudron <echaudron@ovn.org>, Ilya Maximets <i.maximets@ovn.org>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Vega <vega@nebusec.ai>, Ren Wei <weir@nebusec.ai>, xuyq21@lenovo.com
Subject: Re: [PATCH net-next] openvswitch: give the CT limit exit helpers
 their real pointer type
Date: Mon, 14 Dec 2026 13:47:00 +0800
Message-ID: <20261214134700.279521-rreply-sashiko-xuyuqiabc@gmail.com>
In-Reply-To: <179709719353.3148.14967153745102435017@kernel.org>
References: <20261208223639.82501-1-xuyuqiabc@gmail.com>
 <179709719353.3148.14967153745102435017@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

pw-bot: cr

Hi,

> Does this change actually reach the construct the commit message blames?

No. v2 changed the helper's return type, and the warning stayed on the same
line, because `__tmp` is typed from the replacement argument:

    typeof(ptr) __tmp = rcu_dereference_protected((rcu_ptr), (c));

With a bare NULL that temporary is a `void *`, while the value read from
the `__rcu` pointer is a `struct ovs_ct_limit_info *`.

I rebuilt sparse from the LKP report (v0.6.5-rc1-94-g0d159c10) and ran it on
net-next a53bed05. Among the variants I tried:

  - the call as it is in the tree                -> warning
  - v2: typed return, bare NULL                  -> warning, same line
  - NULL cast to struct ovs_ct_limit_info *       -> clean
  - net/hsr/hsr_framereg.c:103, same pattern,
    not touched by this series                   -> warning

So casting the NULL argument is what removes the diagnostic, and that is
what v3 does. v3's commit message now blames the bare NULL argument, which
is the line the diff changes, and quotes both the typeof() line and the
diagnostic it produces.

v3 is posted in a separate thread:
https://lore.kernel.org/all/20261214134531.279131-1-xuyuqiabc@gmail.com/

Thanks,
Yuqi

