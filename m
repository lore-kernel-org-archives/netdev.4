Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798751354;
	b=NeHfCgaQaWbxi82Wt01mDp3cNSXcznhbPKNlG27N78qDnKK0dPvYI3y3M+4BReIaMcwu
	 yORLS9Ihx4dx5KUdxM+bvJOcJj4bt1dP4UsXujhxHWwKC6Vm3w8i4v5fWd6wvVWfv3TU1
	 fwFCaWPj6uCM6XcK4hzwK1Fdbi7kPqP610YZOyfrnxxGN1LVBfZMO/QODgBIi6T1JNwcU
	 H3hxhoTTzqZ5HdSjW03m3eN5ddh4tF1VYi4k/jkYNqH7NVXVTB/enX21enVIprYBNDOxP
	 ButDpBnlDtCj/KST3P5OlcXZkrvLqw509MHJlGVhFovwBlHDrLEiquO0qfdtggcJ2Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798751354;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=PwHF7iJ7Gk4NAC+CWrY/IHghdeVncn9Li+Et5Ot1uls=;
	b=LFzS4J038TgIIoyQz/ACAWgdEfpWXz6YTj8xhef0V8dCYPbac83i76253JZ5uzPbNq2d
	 0MQnLDbIbSLanptIWeQ1QBAGULqDB83Cf8mGnonKIaJc+nx4HRQLvZzuyJZ3k8O6eGJKI
	 SUjs/mS5wWx/TF7ylTrOg/71myAY/guw+fPk20A1jwoOP/dipcH90eCW01mxpwylgl1xk
	 QPsGyzEjNtKt3iChZw2xn/n5T30UboPCEoCqgdBQnRpfv0z+MED7GLky66Wj2+ToGqCBb
	 UkE6pHYgatNngyDKcf5EHE8+9okARYd7LKd171jEHxTGumAZNbrmjtP/VZLZG2Rdm3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uz+EXoeg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A17E606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 21:09:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uz+EXoeg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 406D41F000D4
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 21:09:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798751354;
	bh=PwHF7iJ7Gk4NAC+CWrY/IHghdeVncn9Li+Et5Ot1uls=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Uz+EXoegmmocki5/ELa5CXTxYqb/9+F5baEybzn9uISgTy+N7n0gt/d+TADMZhIKe
	 L5q4ksLqF/1bp4IExshL/qIixtO8PGjPlRD/P0nmKhAu7T50NKo6zL5Jm0yT1FXZCg
	 zVIFUQwvkag7uBF/dWeed1aP4ZlEk/bW9408kE/2aeNkQYB/EyQaqkD0OMHjqwasZ+
	 7CZDQiyMjt+862yC8ulzU0XRhpAryXp3zCMWlhy7DoqY9U0i29hSKFv0lHurqHIEfr
	 tvL4Lyo4+y8/uC+6TFyLBeaHETXsES1ME3Vj+gO7l2WVCJSIy5P14eFngQBKRr2v4W
	 Z/OYm0Qop8DUQ==
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c5a49171e3so6022325e87.3
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 13:09:14 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHuj6zQvOmyrD9FV9oHB1Mbs+EFiFDDGecMw5HLa1UPQKhgNSY+sx1DjGfiNZsQ/RYqk3E9PM4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGK6fSeUMYXWuLeJBPvUuQbK7Z78X5VppiuG3IGbyO0yVy1fVC8
	6DKV7sz6xj1f2HksqDMVZNMSLJWeimIGnZdexmN5gSnvRvIgZL5NIOebRAlqq9xHpZ8mmz1FkIR
	P8t4/rmmL0EpzTn6G8iVZHW3TqrkUk0U=
X-Received: by 2002:a05:6512:10d1:b0:5c3:a253:222e with SMTP id
 2adb3069b0e04-5c5a3cfdd8fmr6681748e87.33.1798751352859; Thu, 31 Dec 2026
 13:09:12 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228-dcb-app-mask-v2-1-77f6b3258096@kernel.org> <179867131793.2435140.5835598558744051922@kernel.org>
In-Reply-To: <179867131793.2435140.5835598558744051922@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 31 Dec 2026 22:08:59 +0100
X-Gmail-Original-Message-ID: <CAD++jLn_Oh6ESmVXQEm59=vYHUeP_Frptnjqg0kCOhJBa7X4fg@mail.gmail.com>
X-Gm-Features: Aa3M54q1qICikgqoehF6sUL7OY_Zxd74NGmFF1vHpGiiCOGOkFfWwkpac5dR2ig
Message-ID: <CAD++jLn_Oh6ESmVXQEm59=vYHUeP_Frptnjqg0kCOhJBa7X4fg@mail.gmail.com>
Subject: Re: [PATCH net v2 1/2] net: dsa: restore DSCP mappings from the
 remaining APP entries
To: netdev-bot+sashiko@kernel.org
Cc: o.rempel@pengutronix.de, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	tgraf@suug.ch, andrew@lunn.ch, olteanv@gmail.com, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 30, 2026 at 11:55=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wr=
ote:

> Should felix set dscp_prio_mapping_is_global, or should the helper take t=
he
> other ports into account for a shared table?

Right.
Felix is a bit special here since the DSCP mapping table is global,
but DSCP classification is enabled individually per port. Simply
setting dscp_prio_mapping_is_global would replicate the APP entries
across all ports without taking this distinction into account.

I think the right way to handle Felix deserves a separate discussion.

For v3 I will restrict the DSCP priority reselection to switches
which already set dscp_prio_mapping_is_global. For these switches
DSA replicates the APP entries across all user ports, so the local
APP table can be used to determine the highest remaining priority.

This leaves the existing DSCP handling on Felix unchanged and avoids
introducing the regression described above.

Yours,
Linus Walleij
