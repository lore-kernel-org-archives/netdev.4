Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.132
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797751572;
	b=o1E74eES8Vj/9oHY0r70q3SdcFrWUiU1AucAsUDxEmz3qr58rN4LknsQgoqNeciKLrGG
	 BUxheYDsexTrEiJInktJzE0/RTV7h8gQP0TqRiWVQ3koWrbGP56YZ1QDYIPHmnNprUCkA
	 L0Jb/gWsvUb1rkXvDE1+bWvZAbVZVCid3eooYjvzGQFuD+K5VrWHPUtr0vJk5fQ+45fSr
	 cmOi0c/MndeWB99D/gYCVv92SeEVIgpoPDApetw7lmnuhr7bg8hlmWNxtIbQFf9V4ooUi
	 Bi/n+6Jpm5FzkiKIdhaVbjQ4IHwRkpFJCrnm2izXeY+u39RxRS5uyRVTi0zwBY8yTzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797751572;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ntgwbxUFxMpbdT9V3PyE0JLeHlj6NtVC/7iOg832QuY=;
	b=ze8Wey7X1wXFOufPJQOplUzKLV4AX71yvKH8TE/x4861rKlkcY5OCH7cWOYGmJLbLW9p
	 Dc1k/gqMH47NWw/gsn/vW1jRMY094WZCaz1GwBjWcNLitZF+FPOJ864wBpiyBOZ9608sz
	 v/iO5FgIkc66KX+xqfumCj04Nqo8PJJrg+fuKYkkBBxM7s0HyWqT9pkGNYXEX7ivH2MPZ
	 WgUKIkDN4A+W7nX1y2ZbAUxu9zx9bE9xJIHlacSeLsy+LiWAnZ3/v/wvqDxth0wAn5NFL
	 sV4gjngitAr4iDynrpaxNyIj/4lBCBwSKL/eKlIBq2pZb2aDyqmnuQiBKNqCLDexScA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CTK0tTta;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.132
Received: from mail-yx2-f4.google.com (mail-yx2-f4.google.com [74.125.224.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BBBD606A325
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 07:26:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BBBD606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CTK0tTta
Received: by mail-yx2-f4.google.com with SMTP id 956f58d0204a3-681e43fa1dbso321820d50.1
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 23:26:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797751572; cv=none;
        d=google.com; s=arc-20260327;
        b=AabeoRn8jTuCoFC3vG3p/1kxwtXh8qN/5qNMD1aiDyio+r364DOoPQ0fTBMhyyEcr0
         K8FVvs+5LP0OKgktkThhn5PSdEwMXPsMqT0ZVaXbFg1rF1yfyg/+vyQpwgHeO0jiInso
         aF895gaJBZpotZ2+Mg65/7cICuuk7iSTWHjyJ0I9/ZtsuntLQ381aNZCAyyIKhejJgQc
         83gYTiox5iFkZfhHN/UUTkEhhU222ItXKyK3irAbZ13kc+auc7rh3f5H12pRzJ1ps/fR
         BCqJ1Xk1gaxr3ZUjtakXb5roq6XbTmGQtP7u7lsmqqv9snrLpkyo019o+hjWa/57I9zO
         qgoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ntgwbxUFxMpbdT9V3PyE0JLeHlj6NtVC/7iOg832QuY=;
        fh=yCUE74Yhgn7ERMyphJHFlyGXS7Rfhfg/p1MgeuwIXaU=;
        b=axLPMA8hNLO4yqFSncxS2Ajks12hjh+EhsYRTyBv3ywiEHQz33a/m1T1PwyPnc7aTd
         aOHRAtr1h7lU71J4wKMBavlFSjkHQDJqwgds3riEIo2EUl2lfhaMY7QOxsZ2EZeafT/n
         sFrSHc+E6/5L9y1Xg+43h6mb6WOA7ox36JHWxW5AFa2iBgQNMaSaOD36aTmQhr+93owi
         CDqhaaIqx602XCFgB2AS8KP1bg41cLAR4R/ue7DlRubg+aF1luJa5LIiH24Xuon0f8em
         QMEPzIROvFY5ZueJC+WZqnvTfT/MAFUsnL8zm5DpwDotEX6/SqONe8uyCbmW2YnP06WO
         Ed1Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797751572; x=1798356372; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ntgwbxUFxMpbdT9V3PyE0JLeHlj6NtVC/7iOg832QuY=;
        b=CTK0tTtaHJwDNnj+vc+9pcJNrUi+LrElfrRxVHF1/JTd4yxsiY9+GOhjUxtnKPZ46C
         K7Zu+BOZ+UDn+Tc7pPp21hyprWxwTpfh71f0D348PYGnV4qSYZW4HMho/S7ASCjPXcgB
         qxfDzkwhx4QEsQwMk8TGFkLDRGzDW+LkVeBifAu/NG1pUmFDhjniSeH3au0rxCKuDHhk
         p3OaKWOJ3OiTw7niEWRxE4l817e/x5zUf1JjXm4kMPeIFD5lTd+i5+QPnVOuVHmZ9ONB
         Ys62rG1txsjKEasBJWWh31GxQOy3lvxlWg/Y6C0V1dF4UGhj8Hw1pCz1UEeOrUvL5/yK
         JwYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797751572; x=1798356372;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ntgwbxUFxMpbdT9V3PyE0JLeHlj6NtVC/7iOg832QuY=;
        b=qoYJVeSITT25MAhO0xp0jmIzdToHDOqBNQisaNoNdH5EmPhJSo5/IgPGzHi0tcWwjV
         aVYBeEV0mTVnMtwdcHUUruFG/9SA00rCeuFAohRMn+k2I6Qhj+a91TBWiSURMU+eqW6t
         SVOoBLXF8Qe9DtuQ+vhnqtEUyoEuV7f8+YT2SuZjEMj9BPqRg2G3cPHWXWKe5zrk8GE7
         ELD2RZzn31JLUkTJFYzzIyGH/sEEiyHXivVbjsHqo29Mo7v71EL8/LhFgr4+IRJ+nF5S
         A6kxiizBgLSjDR+y8jno92fkFxOVHGgaJ5jQjI6usfPvIejoU+L1/JdlBZfxPbJInAcm
         9aMw==
X-Forwarded-Encrypted: i=1; AL+hErFjUfns8EdD4roXIpbwzZXHbzrW9pmXFeHNbYywdK58VOI9pndV35R8dsmj0H4/dwB/K+BcNno=@vger.kernel.org
X-Gm-Message-State: AB4q+uHw/Y5HS3j+QNr4ZQ4dwb8TMMiUokOekLFoHDc7kzy8KY/pbNXQ
	Cb2/huerqZs9oKiLQoG7gs857tFfD5Hb9eqYuJZpdsj736yhTOAsulqDfAFwJoJOwdGkexW7KMi
	KTpEcrgiB+7FiwFurfpBVmqHCqb0pORI=
X-Gm-Gg: AZFdTZf3DmPPaCGiS6X/AdzXfLkLRHstvnZEGfIFejFa742gdusne/zrz5kgRPFeGH2
	XtxucFlPFkIv7ujxwwzUe/EjjmdkHj1YPe9JZATpVpyp7inu/70RZYCaflxlinSYfS73iJmon0z
	kyOvCpwzpmvTucE5kRFqZgqwsZQtI5NkooWsudmbpsKVfM4Gv/aNpv0Q7AEC/t27XZKTf3E99v2
	qf8/xQW1wlkSlAlkAXVFyGzQGOIk5Th70UK0uBQm+R9M/nw1iRm3TJsJsgCiW3DToVaxikrwZoz
	PzitYzaDbKWeeiS4KbtW05X4u3FQsa9pJ4IaWyg17D+DkdG7lMzY8UyRxntJM0Afq8OgOvnUjf2
	+aWcU4PlVAQprnuLcNa7vzkkjVBBFn5Ll/kZm9wE4zJKPaEwX+mov/UB+E4c=
X-Received: by 2002:a05:690c:c95:b0:8b4:da4e:ef2f with SMTP id
 00721157ae682-8b8e3396335mr9962847b3.30.1797751571670; Sat, 19 Dec 2026
 23:26:11 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219043310.3857143-1-l1za0.sec@gmail.com> <179765524472.382735.10746955999223823198@kernel.org>
 <CAAwbnpcmHS35tdbWNTPv1Gde=7R1nXMe3JOQZ1HrefLgwxLaoQ@mail.gmail.com>
In-Reply-To: <CAAwbnpcmHS35tdbWNTPv1Gde=7R1nXMe3JOQZ1HrefLgwxLaoQ@mail.gmail.com>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sun, 20 Dec 2026 15:26:00 +0800
X-Gm-Features: Aa3M54pqeQyFqSUAH5wu6ldDfTvyvdNDctEm0daVxwQ9cIqBHphhYjsO0VsvuB8
Message-ID: <CAAwbnpds-iL92051dNibgr_DXpobiumbQ78yR7Qr+w3h2tqzNw@mail.gmail.com>
Subject: Re: [PATCH] net: openvswitch: only export ND data for zero ICMPv6 code
To: netdev-bot+sinfo@kernel.org
Cc: aconole@redhat.com, echaudro@redhat.com, i.maximets@ovn.org, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	horms@kernel.org, netdev@vger.kernel.org, dev@openvswitch.org, 
	linux-kernel@vger.kernel.org, Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 5:17=E2=80=AFPM Li Zao <l1za0.sec@gmail.com> wrote:
>
> On Sat, Dec 19, 2026 at 12:40=E2=80=AFPM <netdev-bot+sinfo@kernel.org> wr=
ote:
> >
> > Hi!
> >
> > This is an automated message. This series looks like a fix, but its
> > commit messages seem to be missing some information:
> >
> >  - How the issue was discovered, e.g. hit in production, hit during
> >    development, syzbot report, manual code inspection, LLM or static
> >    analysis tool scan.
> >
> >  - Whether the issue was actually triggered, or is only theoretical
> >    (e.g. found by LLM and not proven at runtime). If it was triggered
> >    please include the symptoms, like the stack trace or kernel messages=
.
> >
> > Please do not repost the series just to address the above. Instead,
> > reply to this email with the missing information, so that reviewers
> > can take it into account.
> >
> > *IMPORTANT*: If you do repost (for other reasons) - please include
> > the relevant info in the cover letter or commit messages.
> > --
> > The evaluation is done by an LLM so it may be wrong, if you think
> > that is the case please reply and explain.
>
> Hi,
>
> The issue was identified by a tool developed by our research group.
> The tool combines static analysis with LLM-based analysis to identify
> potential bugs in Linux kernel drivers.
>
> These issues were identified through analysis only and have not been
> triggered or reproduced at runtime. Therefore, we do not have runtime
> symptoms or corresponding kernel logs to report.
>
> Best regards,
> Haocheng, Yihe

Please hold off on applying this patch for now. I need to properly reproduc=
e
and verify the issue before resending it.

Sorry for the inconvenience.
