Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798513544;
	b=EqpB3v62USJbBuLP3i0aS8QOUQwyA5GsRqRQ45nYCmSmCr4Ru/9vZvOuZcy14kVGwJnC
	 3Ca00BIBJgrzAUlsX4iEaEm7xShD1IRvxkuYMhJ7Q5ikNS3mkqAaqyeTWm6hUcQAipku2
	 DuEZMrsTVncRzf7XcMkK/+91MuXbqNpj1gdpd2W9JRNy3/cRvKbtdnf7RxeQGpQvM8OSl
	 CthlLQy4cXXIUuLUPQEAh5IalG291fmlvf0S+D03fqpoo1U9EdIZ2vQpy5hzk0mF8Z1he
	 X+I40p5kVRcIb2RHa9hge/BRROkvP91xF5W07it0oDDBZjxSGQxp9M7It49A+XcbVeg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798513544;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=DQnCoG5Ps1M6TOIXbISmNWgDm3fQRpejCpiae/saFS8=;
	b=Qeaez9Hew2mypGgBvzEOgZqvuCZacho7so0tlSVZy33HQjlCzPGyi1KmaUAo6xyHXR+B
	 XnbtDMKb3lXu/0fL0QqQb5FlcmEmI/oE9pjz6Kge2ESFI2L47P5DKYJloFM6xvi8/TmQu
	 R7VACYSUqyTZAMReGVYr87XjbP3w3RVeNB1tRUYKgy9t3bWOYdWd7MB9kxZrCJJ3NYdBt
	 tZj2So8SeLi1bJbl8zziv8Gfu1NBpbkhasRopcC7iH5qTl6sr7K+JRlX4hs8+3yM4r31i
	 ni25qE5609BEJVVw+NaM01HxauY1pe4AwI/ogAf8in6UhC/P9FzDlNAFsihkX7zN51g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u1odE2p0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95EAF606A335
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 03:05:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95EAF606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u1odE2p0
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-9265cc57429so37278286d6.2
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 19:05:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798513542; cv=none;
        d=google.com; s=arc-20260327;
        b=KGPz+1BsqaV1aUwJPochHdoZlJ4x6N3oC9zJXhu6MVPqt4zVWCFniuDX/4ifiM3ZLp
         hL5CMaJWF/swOkaIfJhx7xthQwVVHQQSo/1G1j1Zx9vPgoKxHtA+qHicISkORG4RT98a
         iGfO5eA0bhYMi8VHFxSb7GU/G0wICwfXKYpn6M8DKTMatqmavbesbLv+ISr6nmVELHjC
         5qtANQIKUTbMNl8fF9exVk7mD9dsYUaM+U7r36d0Pf+f3KNBLdUXxjMMZE58oPo3qMKI
         lQH4GHSbMr2ryHz3hkx2AA8pEhg/YLRn6m9pl7sWGX2sYvRECUEV5Q4s6522y9Oh5lxD
         skdQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=DQnCoG5Ps1M6TOIXbISmNWgDm3fQRpejCpiae/saFS8=;
        fh=2esaeWDp6qpWArrE1VaC/KtNiB23JYJMaznYc+ecMSk=;
        b=R37nPhgnxUhojinStT1E7A73TmAIwEanKlZ3b8qiQXDmuusNeZ3aNJsG2Hy+m1qXLQ
         6U/IL6gQ1d5C7vWhBkEQfmjUWvzqzck0k/KhBVkoJ1yIkRnDG4+Ec5Z+PU4PO/dKVMJs
         LXGDnV9xnzZSzNJv3JIHrIZ768ymzy34VnlztG0YISRRmpY9TVnbcb8oQp8/szVMulRa
         4AEo2HNdo594fQKraAy6MRaKnDOSiGLMnLoG0V3VEJnKjC5sApTIAnzjuWZOcBDV+6PV
         qPDmvYpWBWU/Vhlm33iyqd6xqbbUkBV/Sn5cxrrlN6QdXKz7L/hBx5/Mn6aTWiCFiw5N
         X7iQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798513542; x=1799118342; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DQnCoG5Ps1M6TOIXbISmNWgDm3fQRpejCpiae/saFS8=;
        b=u1odE2p0SxT0uhWBexzAFt0zVszZceckRhpXLpnj6TUZfQpb4wxMDNulGlI3HhAf7H
         0+7kHTDXfEpHRXgygS9hcFokD8gdgUywWpr+7P9/QMQHIb/7oOzjc7fBF3pzfOfOe7+w
         yLzednoBBOxXMkQY8nw6xywlBnH+fwpsB8DuqyG617Qvz3M8IRVvQrskIRShzi7Q9fLa
         Km4kB6lq1aG0UgB68bsfUNDWCUkL0rV+cROIC7uu7hpyaLlzNJVAqvnMuqzWpvebfhMv
         l/vh4JLPkQEYi3eJmsW1SUvy+ku4F8KYGz/0CHIu8+KWNfGL1KgcB76M46U1fA+vWlU+
         IlkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798513542; x=1799118342;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DQnCoG5Ps1M6TOIXbISmNWgDm3fQRpejCpiae/saFS8=;
        b=e99NNJY/CHrIbyPNzVNqTufH4IFhCQFz8Kq93Uq+wBAG6A0ICTylHCFEXL7lX2icVt
         4bl10Bmwc+eHyjVQgDM5qShVHDgJCHuPA7VmizbTNqCdnYsoLoEEGQL1WCMuBjTgkaZW
         wW0xQwXjPRYn6Pofj7WpLAtXKDs1tMonruJTWvUp6l1Ol33KT5Jk5C3dJjHUdjIaI9QZ
         jr5tmcJkQaOtlZv7CEJDcbiuVjvRHIptgMyrbUwYs6tjkzxKrsYhfBSR0nnzymWQVF57
         Tkj62z65J6ykLW9f7IK8CDXzqdeX4pdUX1bkL74gwYsLPCQ+uHsiDMMrnN6qP/GB2JLm
         +gFA==
X-Gm-Message-State: AB4q+uG9g1ngKLYM9CFSZ7xSOTT+bdG6h5iKBoBpMq53SBPxNZm4nUsy
	d4sej2Os7gP7ABBmYoS1eBti7zp1F6om88IiqPSt6o0Sa9ygVhVWfz/Demv2E/fBwQv5p9+wU5L
	qkyIIPMBQwPoQmTFl8mUXrvj294i+WSA=
X-Gm-Gg: AZFdTZeOt0U0nevoiwdtBTzyBvzURNnvNPMi4cjT0rUEqYfFoubgxVFt1FXwE02g4Pg
	oJGQYjHxvGKErEyeZcgsRI4cdNeackWhKVGbSZJ1Y7V/1A8EvfusX5mkzNeoXjbO0IH/Dv/ORMR
	i+GXZwWqUlPcwppb8NVCsvZjGCtEq6YwpbQXexbKy6MvBNGDARoBrBEnjU9czYn/8MkS3oVF73F
	iAOJ42R6LnCrS2Hj2aKsebXHT2lqSULOOknOfduN4xqj8Sv7updSHnCrYnnGPVNYhTlsDIgBw8M
	k5G5VXzkr2/EgZFhuR7x74SopfY3zoe5c6R0Wd4KsGdAXqbX2LHVzyj/hZKR/CgH+JXWpB0JQ8I
	Vr9JEL58+f9sKO6VcJHa7lv+lXMZwXA8WeAiT6oSQvG0aPlxhJc09vwjaYJP9gglwAupCq9GUWk
	fzLs4DQIzEpptIkV2+70NqLt3RzwgmCrnJwIRE12s2CJzIfKfS/t3o/+Y4aWXv875hSPwfQA81p
	+5gBLL6be/QJT3iWExSxBT5NmRNUkFez/d6lkE=
X-Received: by 2002:a05:6214:44a1:b0:921:7f60:d54f with SMTP id
 6a1803df08f44-9249fc99905mr374673886d6.25.1798513542533; Mon, 28 Dec 2026
 19:05:42 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228221204.3204097-1-valentin@devling.xyz> <20261228221204.3204097-2-valentin@devling.xyz>
In-Reply-To: <20261228221204.3204097-2-valentin@devling.xyz>
From: Austin Schuh <austin.linux@gmail.com>
Date: Mon, 28 Dec 2026 19:05:31 -0800
X-Gm-Features: Aa3M54qk561dAMiirrmLr2-9tN2OflTj45lQ8IiVAG69m35XdlaDYrDTXGcPOsU
Message-ID: <CABsbf=EY2_jpfR3q9L38NM0Tj13=kDhbYHPXgzGjckrcLtF1qA@mail.gmail.com>
Subject: Re: [PATCH net 1/3] sctp: copy a fragment for reassembly before
 acknowledging it
To: "Valentin D'Emmanuele" <valentin@devling.xyz>
Cc: netdev@vger.kernel.org, linux-sctp@vger.kernel.org, 
	Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, Xin Long <lucien.xin@gmail.com>, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 2:12=E2=80=AFPM Valentin D'Emmanuele
<valentin@devling.xyz> wrote:
> A first fragment now holds its copy while it waits: a peer
> can make a socket hold up to twice the memory of before.

Tested-by: Austin Schuh <austin.linux@gmail.com>

The factor of two looks right to me from reading the code.

skb_copy() copies the whole packet buffer, while sctp_ulpevent_init()
only accounts for this chunk.  A packet full of small first fragments
gets one full copy per chunk.  sctp_make_reassembled_event() already
does that today, so I don't think it needs to hold up this patch.

I also ran my SCTP receive tests on this series, and it broke none of
them.  They don't make allocations fail, so they don't cover the bug
this patch fixes.

Thanks,
Austin
