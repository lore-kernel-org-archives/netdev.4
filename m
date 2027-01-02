Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798900500;
	b=3KSZAxHcxnqzbNyWoxk8c5v5P6aMwGfFMokwXfXqLoomysI4o+mTzRHPfYN7Y9udJBKo
	 X4Xvo4N4q1ZkGbE0fkm0Yx05iGH05N5kGpXg5sQBOrLr7z1FnIv/GBlTpKXPusiF9jw3j
	 yOt/gGPuYlwAYooOiiPrnqT+B4WAVFOFW6wV5R/BFDVMrzCWuW7i1f9uGJ0V2G8sHvtpn
	 You40XffW1waqrxr/PT3SnhuT7FpZXBTx5SXORbuyZt+Lk8ZVpkxdskEiRUcZj1ih1Jfc
	 ratGwTZ2vzjUtvqxb7s5qCs/LpvUjCEcYHnU9VDkU6iGdryG8pBGc633P5Bl/jCvcCw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798900500;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JupDqxrS3bpRVlHpFdKbwsMQYeWuKtgVQ8CMSh1AhWE=;
	b=5HvXip2ULjJ3FqggP2xOrn6nOafX8Xzh5n6xwoAz1PVGtA269ZZZ1qSIkLRnXoaZEtZ6
	 NqNMebQkIbrDPY2RAlw1t9leam4zAhEeyA6m9CEB6fHU2So/dIUtCdYmEOuxBhuyCSf4t
	 1AkL9vU1tTe+uPhP7NFUiNc6Yab8VQyYIBhdRJvgVGoczMdHXtyI82PXf0xK4PfWngQLy
	 GhtJaE5WdjKUpxN0anEQAx7iLKjp/Ohjd+grba98x8sl5Wc80DJtqdYio+OaWLnIc2cC/
	 tPtZ07MNL9gWRqYoRayUFGvd70q68xyqpbLt2Isv2ds34b2pbS0Zq0XWXynFGKMnApA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aAdklkZs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FC11606A683
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 14:34:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FC11606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aAdklkZs
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b7e7436bbeso76629227b3.2
        for <netdev@vger.kernel.org>; Sat, 02 Jan 2027 06:34:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798900499; cv=none;
        d=google.com; s=arc-20260327;
        b=I3eZlpAQoh2w+0jMvEc0LnrC1wJMWN/6BZ5HShu+VjDU/WbYgHVem3HAKqLBFUR6YX
         7aN6/OP7P0uvzetYsChsEuiE3oy22cdsvcwMCtzLKr3im6JsjVobfO6twlx1xyfKmZXH
         g+cb0AXseWhv2gwSYG2YP5p8mjsbl4ReO5U0FG2bd4dKWWBhjZkqUDFk/sLKCxRFwnDZ
         wqZRC2yFt8hnRtkiAW/6g1DOBM0koDa1X7mWt0F8igSThFN7gxbp349qCagXQn/fBhc/
         Ndqe7EsMuHZeOgM4ExavGxYQ9PPmWPUpzzKLi4dS0+JrHaJn9zyKvmLo0S/k+Vh7UVFf
         Hm8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=JupDqxrS3bpRVlHpFdKbwsMQYeWuKtgVQ8CMSh1AhWE=;
        fh=EAfHBrxn3AwP+RVGZCEjevDUb0YHzNLE1hShk88ViVM=;
        b=b/8FDhRoxOcIOoqp9lRiKmpF+fMU6ohvTpYRzGClMfR749di69i5g06b0kMuITHLQO
         eX/L7ZKIK08Z1T077wRPxKcuQoN7ulbulIMqOqBlK+of8XIwtasaT6c0PIre0UHrRsfK
         SkoxYuC1rN/O61BNgnrtbBTfJiZMGyYsilO8epD0EpkKnUS85QqUm6pedw+6ifXncQsL
         0lRPRbKecgpYqQXgD6UBWL9qgt+tc+64OdwUr6ISHNkb9l4S+lzI11RdcIq9iQtsyu3d
         5O/0iw0ltV+Pxe9uvfuLceFR9lpnMEfDuv18XBR+Yb0Qe9zFvmrSZaSH85sYA7ff4s0s
         Ndgg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798900499; x=1799505299; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JupDqxrS3bpRVlHpFdKbwsMQYeWuKtgVQ8CMSh1AhWE=;
        b=aAdklkZs+O0PI1vqahBySMMT9msAm2EuM1WVgF/Ykv117GKXA4TFPOnt312LlzBUE4
         8qb9STBo0WK3wgcqxXnWSs38Q+S/2/iNHGvsqTyg5yHmpTvgV77odCAotcR7dGlAvJJk
         1x2EKwmo1fisAt7r8qbB+Xu5evypw+c242ZLAh9ToVD4jbOAetOCuvuHHfmXXMdpOBRc
         c0XApaQAbVr8/edTDeHs9VrTQJYPqD96NGJdX3RV+PEkV4Essf01DE9IMdiXtnFNj2i6
         zZgEYRqbXgXpcFhllBp8uSiXxeTH4bH6Z/HZY0MjGuzutfHXliRKJDvzxoeREkFJA5S4
         nw3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798900499; x=1799505299;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JupDqxrS3bpRVlHpFdKbwsMQYeWuKtgVQ8CMSh1AhWE=;
        b=uK7ayQfGYcFVYoiI3OaU2YfB+yNAcInlLA8bOIiZbd4Q8elAtLdSFocOOhlUD4r9qa
         4shPFagia64T5r5VtoSCyTDJMadHCkIFpXCOKwid/+95krgx+fS0CX87jEVKD3WoW6q6
         KhE6noEfnndqRYJ1D63bg0iBPp0rLhxXawqWwA0RIgyBT6lwzQP5RCP4HgjXd6xubB2A
         pgMAXrL11NGwMaHK7S3nuTNfjq+TcYb8843Ekg0WRiGstRo7ieGziO0eUWkZXxu5U+ZB
         TiE/QsRTKF2q3N2JOa4cPPE9/4I/ptEI+YtGlgXW4Pt+QpA0jhTARF7WWouEiTNFUY2d
         CuBw==
X-Forwarded-Encrypted: i=1; AL+hErG5yHHYUIorT0v6ThdJkayJSoPUwQOavVK0I+KN1L/hqXhg5G7Tlzx90nL8rAHWRn3WUYYrNZU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGT+Y/lvTlh7d+HasASRrYvn9ztDIbcWJgVyDihKIOzgXfCUjx0
	zMMUOK3fFQwDFtjL50cxK8WXyIGnkIL4hsD0AflM3EjFrpG1pET4XXqvI5JzAx3UYEyjKuQmLE+
	jU7iI8fVRh+UBeqKLdbuqPJ34xOrXGcw=
X-Gm-Gg: AZFdTZdNVZS7ifjgdvTeg3hBeKw3k2Bu6ngvmX6T6nnzYHRByj8IwnwUHcIyRp3a8vV
	8rhpFGPiEHjwcQrffVfc1Agb4GHcxaPsgIARX1L0iIR27gjoMZDlamP1puKxcJMTvjj2izmUI+v
	Hq5E/JpEdzg9NEicMcvbwkL/SrtY8BD+5JifreKi12PQsIanqx9F24GrTEqnsohf3C6Y6F3FT89
	cf1RARQmkt6MFZj+g6T7CNovmHH3Oa4cPTmXyrxVCa91F9TOtL2uk2SFpiccNbnpJyzNoZSbnkW
	QzlDxlcvbARC0dlg4rm0bjTQTZHoWzxyat46JVdieKxs63qgklhVIbVFM2lHlz3zG6cj3kFSVFn
	wnfjbT1Us1EyyXhZy87twJqzBrRY+X9JyHMmhZmnkO0B302zIq8chWTKuF5C8xoNRb0Nl1Qa99/
	xPEczJq4+zfRjkavY=
X-Received: by 2002:a05:690c:e3cb:b0:8b9:3ac9:ca36 with SMTP id
 00721157ae682-8b93ac9cb62mr67021287b3.99.1798900498641; Sat, 02 Jan 2027
 06:34:58 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221180854.2398402-4-bestswngs@gmail.com> <179809259157.179043.1785032580392231265@kernel.org>
 <CANgPUi2SoikKG=_B4d2CfpSbVsan2KnpL=RXVGV7Yk9QYj8GEw@mail.gmail.com> <willemb.aaf6b7aa12af@google.com>
In-Reply-To: <willemb.aaf6b7aa12af@google.com>
From: Weiming Shi <bestswngs@gmail.com>
Date: Sat, 2 Jan 2027 22:34:22 +0800
X-Gm-Features: Aa3M54psnZPSHQpUNba3aBOb-TNdDSNymcNNIFW_ljX02mRCUUw56A8CxnTNKNQ
Message-ID: <CANgPUi02AL=d=EMODeMqaiAME_r4wzk3V8TbJTiGoS5aodb2Hg@mail.gmail.com>
Subject: Re: [PATCH net] gre: derive GSO outer header length from GRE entry mac_header
To: Willem de Bruijn <willemb@google.com>
Cc: netdev-bot+sashiko@kernel.org, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, netdev@vger.kernel.org, 
	co+e2314469e27fe82e@bugs.sh, xmei5@asu.edu, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Willem,

Thanks for applying both patches.

I'll do that next time.

Best regards,
Weiming


On Thu, Dec 31, 2026 at 2:52=E2=80=AFAM Willem de Bruijn <willemb@google.co=
m> wrote:
>
> Weiming Shi wrote:
> > On Thu, Dec 24, 2026 at 2:09=E2=80=AFPM <netdev-bot+sashiko@kernel.org>=
 wrote:
> > >
> > > Thank you for your contribution! Sashiko AI review found 1 potential
> > > issue(s) to consider.
> > >
> > > Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 0 =C2=B7 Low: 0
> > >
> > > If you believe none of the issues are legitimate, please reply to eac=
h
> > > issue of Medium severity or higher and explain why the AI is wrong.
> > > If any of them are legitimate and you plan to respin, please let patc=
hwork
> > > know by including "pw-bot: cr" as a separate line at the end of your =
reply
> > > (one such reply per series is enough).
> > >
> > > - [High] The fix covers GRE but leaves the UDP-tunnel sibling with th=
e
> > > same bug.
> > >
> > > --
> >
> > Hi,
> >
> > Yes, __skb_udp_tunnel_segment() has the same issue (fixing
> > nsh_gso_segment() alone would miss outer NSH). I sent a separate
> > fix for the UDP tunnel path here:
> >
> > https://lore.kernel.org/all/20261224130228.2545831-2-bestswngs@gmail.co=
m/
>
> Applied both.
>
> In the future please bundle such patches in a series (but indeed as
> separate patches). That helps establish that no such gaps remain.
>

On Thu, Dec 31, 2026 at 2:52=E2=80=AFAM Willem de Bruijn <willemb@google.co=
m> wrote:
>
> Weiming Shi wrote:
> > On Thu, Dec 24, 2026 at 2:09=E2=80=AFPM <netdev-bot+sashiko@kernel.org>=
 wrote:
> > >
> > > Thank you for your contribution! Sashiko AI review found 1 potential
> > > issue(s) to consider.
> > >
> > > Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 0 =C2=B7 Low: 0
> > >
> > > If you believe none of the issues are legitimate, please reply to eac=
h
> > > issue of Medium severity or higher and explain why the AI is wrong.
> > > If any of them are legitimate and you plan to respin, please let patc=
hwork
> > > know by including "pw-bot: cr" as a separate line at the end of your =
reply
> > > (one such reply per series is enough).
> > >
> > > - [High] The fix covers GRE but leaves the UDP-tunnel sibling with th=
e
> > >   same bug.
> > >
> > > --
> >
> > Hi,
> >
> > Yes, __skb_udp_tunnel_segment() has the same issue (fixing
> > nsh_gso_segment() alone would miss outer NSH). I sent a separate
> > fix for the UDP tunnel path here:
> >
> > https://lore.kernel.org/all/20261224130228.2545831-2-bestswngs@gmail.co=
m/
>
> Applied both.
>
> In the future please bundle such patches in a series (but indeed as
> separate patches). That helps establish that no such gaps remain.
>
