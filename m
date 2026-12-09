Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812627;
	b=xv7AtfNPVTM+5PusEK+5m3JOA4/4cmUTfZ+BMgnMcCHurWkUoIFsS+3gcQaAmmtux0n3
	 3k41iPcH+SSgfTi49T9f+tNCTbOwuXsD3kT60ZhyTrVRe0rSoS+9sYkgVWkdnUF+75GRm
	 dVOTU1NSmqv+fMVeL9GF0OO28jZMH7GxOQaDA3fgbmESjIg786JNDpMEA79OA9lGRJEDK
	 IaZik3PW7u5SUnpUMMFOTrMv6Xu/lv1tiENm0rJopdcT22NvF9jI05O4slqilThSllccK
	 GYg59DDquPG7ymMvpQiESWWGXHh4nHQwUxGm0CnmtX8Ws6U2PX1fo4lDZMRoiOpC36w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812627;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0y5an3uwjlLrfk0+PjNLebs+n1KV/Bg5n+01sxbhLJU=;
	b=XiNS0EeM/49A+W6qREuJ4Hvzw4CrJDTNJv5nISHRpKZZrNGj3o6MIVnnz/ua3qUcU16t
	 TP6JCrUhU3zwZ+pGJAO8JR2HUTYlae/rA0b0uomCZhTHDS0o9y/MTfuf0XC4gI4laXodR
	 B04syIxLQu3+QB+FMyigc5ml67uJy3az11NGSSPeW+HbcGBcoK0xz1UL/WrZRq2rLSdw0
	 q/GnI52KC69fT3eN+OlpVT81efUu0QNL15jTy2pmbZhp4OEmmSYFPVoT6Bz+lOJJqQ9rf
	 g6ePZPn0N5F5d1aOOmnc5RPZU+5jXJLlQblJkvaWBKi6BH9LLyIv8OBs1VDM7qgL8Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IUUhu4py;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 929E9606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 10:37:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IUUhu4py
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A16F1F00936
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 10:37:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796812627;
	bh=0y5an3uwjlLrfk0+PjNLebs+n1KV/Bg5n+01sxbhLJU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=IUUhu4pyaFWUjPMVqy9nt7J6uA4QuDhYehs7ECrZlqbOPnGtE08bGBNBu3o7z2MAU
	 YhC0eoezrGDIczFH3cvwnAnZawMoDj57svGWKm+eM4jSFSmi0YQLBeVnRNw4viZsQD
	 76ZqbuA6uMHhZUI9uXi91nph3S4wjMozTpqoL/kPZY4L0HqDRSmVmOz0si/fsGFfMF
	 OxmO5a4BIaJBVA9bR8NAKQc77Mg6t1bkcKhyLxnVm/DIIwFAbA/w0Ehn6uT5VOpS9q
	 NYf58TeD00b7eZwSuBA0Ec/e6hD9yyz+VzwSilLSnJ7GxP3uZf0id19pWcTTS8zbSN
	 URJQSEFFf1spw==
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c39f9b64c2so969023e87.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 02:37:07 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFydanMB1IHgaO1wXG8/nXrUR1Klr0NiazkUtGoxAA2xg/Zy5XIdxn93eTtgMoRXvYhVu+wPNk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHyzSM1+diUIAdURXu7/78D+i2hhren7ogWFsV9yoby2BgYYjP6
	EioUz8YBZYS2OtPp2AfMzplfyBXU5UkIUgNGVoM1QF6pvMgXPSMUcu6CkJXCHYQHhMYSXWJQVO7
	lW79EMJc8DW8gifhkuHN5WYWYQORbZ2E=
X-Received: by 2002:a05:6512:12cb:b0:5bf:b96b:89f4 with SMTP id
 2adb3069b0e04-5c3a8fe3f90mr1308252e87.19.1796812626233; Wed, 09 Dec 2026
 02:37:06 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205-gemini-ethernet-fixes-3-v10-2-9edd2057429c@kernel.org> <179679900252.3148.1770590101373722622@kernel.org>
In-Reply-To: <179679900252.3148.1770590101373722622@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 9 Dec 2026 11:36:52 +0100
X-Gmail-Original-Message-ID: <CAD++jLk+FwTKx24TAwd=wO7sDrno+eAAoKLnzrzFO_bJBXWmXA@mail.gmail.com>
X-Gm-Features: Aa3M54rpIdVJ5jKQ54F_pbXeB7iNbI0zTRllCdj6bY0k4ukxPxT3-lLs4OrA95M
Message-ID: <CAD++jLk+FwTKx24TAwd=wO7sDrno+eAAoKLnzrzFO_bJBXWmXA@mail.gmail.com>
Subject: Re: [PATCH net-next v10 02/14] net: ethernet: cortina: Keep ports
 bound for shared IRQ
To: netdev-bot+sashiko@kernel.org
Cc: ulli.kroll@googlemail.com, willemb@google.com, andrew+netdev@lunn.ch, 
	davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com, 
	mirq-linux@rere.qmqm.pl, mhun512@gmail.com, edumazet@kernel.org, 
	netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 7:50=E2=80=AFAM <netdev-bot+sashiko@kernel.org> wrot=
e:

> - [Medium] gmac_setup_phy() returns -EPROBE_DEFER whenever
>   of_phy_find_device(phy_np) returns NULL for the phy-handle node, and=E2=
=80=A6

No issue. That would be the MDIO bus (built into the ethernet controller!)
hardware failing, we can't safeguard all HW failures.

> - [Medium] net: gemini: netdev registered before sibling port initializes
>   shared queue

Fixed separately in later add-on patch series since this series had to be c=
apped
below 15 patches.

Yours,
Linus Walleij
