Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797627421;
	b=CWptfFyAqRY9x5i/r3bQQBo4CiLa4x5hLpFZbI9X852mJ4Eun3ReADTQ4gWUbGNw8BQj
	 WyN2ySW4GRkw2lHgneDYC5Q1fLVeEFabSD2Cv4a/H/NuRdgvthYLCT3ZxyIkUjWgdoNje
	 QAZzlcwUy+quZkVVqPLyJlWabzezwORCB6Wh7EFvlqeo7H3W79hjGr0Ldevg36k4bFxRg
	 WJQvXiio8bNAR84lP/Mh49Q6FW0Pr+iF3bfuZJ/xU3knjjbNCyuM2Ubto64HngYw1WuzV
	 Y0iTp9uwtHlwdmd0ncIPjxGwcf0d4JOIn+PGhB1dLn4QOgQkoBMBY/lEPvCLDL/Pw6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797627421;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=IMTfN8/Gz6BQQ9Hqb3acwl8r3kyGaIgGmhlT/Y2S+SA=;
	b=W8uoKkpyp25eo33WJ0qe43CiI5HEM2gUZWHRnrmMx+dN6AgPky8uqNaOxExrHOJti/H2
	 dEN2UsiluQL27jyREF4QCCWzE4EUM6iw8LrXqWt1ckUCuD0lsL8IMHStqXpa0o0E/S5S9
	 a+7w40TB2FQDkmtmTO6Zk+x2G/QRiEhxDjcfgnfNs+Qm3S7VjQoeYGPOH0aXayU/8dP6u
	 OYclBTOXs3AqjaabthEoUr5hbOApsp6S8AqNObzo/A3+H1DsrpNAhj14XmSWm7pNClpql
	 OJ6Cv+CYjBSNUSvOHo5zDT3j7t1CxwfpqmszYqPKIOgJEfJnfhdEfbuu/qNzt/QWfKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gaUWpDeZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18720606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 20:57:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18720606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gaUWpDeZ
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-680c3a138dcso1731585d50.3
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 12:57:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797627420; cv=none;
        d=google.com; s=arc-20260327;
        b=EUHWnm4RIPmaixD8HaArvlKLSRlxjf8ZbBofW35TEl9U8+FnILUJgI2nMbx2r6q7Q+
         TQcG3obLIR7RA84mYVw9Ynl811pHzs4JwJxvQqTK42/Pv+ONNQnI8eBgTqpJlG+RRp4s
         ueD47DG7tDPXWyCniz3+CIbTZ+vFwQ5LdL/0A5W+urYk+Q2tWSjXNkkhLN+7VjMn+76V
         p4hrVYZCBJVDuBqlEHVwfVpYPO+GE4kMpjER+hdI4Qj2i+r97gXs7yVH4sWTqEGZEsrv
         KpqLh/06FHtUJ/H2EZqXBLvl7ywm5hJh/EFcPahhzOTrAxNutIhJbNiaVXNnRYLVFrqU
         gnRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IMTfN8/Gz6BQQ9Hqb3acwl8r3kyGaIgGmhlT/Y2S+SA=;
        fh=oTAcgh0Xw6f4WPnLkvTGNTSSgRXB+ypnm88eOu95ll4=;
        b=c9+AtOTgCFkKhWtYRPH7zG1xhy0zVS7bVYErGNLMaLEaTcFo+gOtnnJx/SDUc/sxzL
         GgWBlLaH0BApBUClt7ttFsWiqlCfJc4Gq4iRSBxmRY2xoDHUAsILU4v/vX5HbW/06YlN
         oHeMHR1ECeujXHaH4TLhHF1r9a01FWtNbCFbjkZ2SGrmYTKZs+mfcephtkRyNDGEddkT
         pCHRmTbzH2LnI3TRcWYyGh48Zj+aBiw6HX2/DMzbY600JzIAzni8hbEEBcjJVw2wDZpS
         Gz19lQ5//ZS3PaKE8sxXA6I3UOgLJMHbAKfXxflZGKdObVSVBw4XSjaqNxFF1cuMRt4l
         wxhA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797627420; x=1798232220; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IMTfN8/Gz6BQQ9Hqb3acwl8r3kyGaIgGmhlT/Y2S+SA=;
        b=gaUWpDeZ7BRXd/GWMrennS+SellpMZxurQtdNESKPn8mzlwhI+eIabtHtzCCUVO1Wa
         Ra434KtbRnucdFYoCAPO5PgkpNByoNy8zE5+hFYrrhEkWvOpSWt+7OERcaQyJXo9Hb7V
         QLpF3b3dGt5xMU88f1lnVDwZB64N5ASmRlZtxzqJlM4nMR+eS1lI4mA8XnJn51JT2N1j
         xOetDNZyF/ETsutx7J7t3tGoNLaxMIqksM5HOUwy6IC8YBy0oj2ks3+K+BE0Y/JWk0S2
         VSBmvWq/apuSiftj7ucYB5fJacmQnmowXrp6fkIEj3+satKL5O4caqkd7KWTmrq3VTA1
         ZcLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797627420; x=1798232220;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IMTfN8/Gz6BQQ9Hqb3acwl8r3kyGaIgGmhlT/Y2S+SA=;
        b=BuwO03zd1YoLDsR3XoVUKV0SghOB9iG70pgEJE+d4WqtFOC2xrLWuzWCUZCxi47pOs
         K0cDcUiNF93a8S8HqDIGJgl9YExW+9wT885/eDbAPHEoD2n5t4P/OHe5cI65oQbJT/Dv
         ipIkcsdQfgHz+iUnov5zJgLrITppx8Oa9Qf5nwacI6/mragtOeikA0Z9tHBNPHc9VWrT
         DyChhhI28Z44DCcQ3gOVW2/MVXW58DbXyws/JrMH8WukxZ3JVCL6v/RMszI2pz+Os+RJ
         zCcEIEmhV6PzQS9nflk+CZoZutmtu9VgGygCrZNmv+ZVnnsXnpmBPamr1t+nyQ8J4OGD
         zuxw==
X-Gm-Message-State: AB4q+uE9Zv5FOSBhBD6ykozAG/AhHMugWTf0D1XvAeOwCmSK+6PgAKoT
	sfHAY7iXgZPN1D7doC/g3kUA0PGCANOs994JxyieIAMY/uTLAIPO+DTOq1OSpK/njLiZ/vHwdzw
	ZeYkFACNdg6h0wnwhEBLnQyEkLAmMNI4=
X-Gm-Gg: AZFdTZeW4Yr1CtRqfLTkdxD5JhwrXnozWGhQ+LTOAQUNHJjduw7SUTmasGp0awSfhez
	FGoaewXcH3Hmf/34j+wCaNHIf+wxWQr/upO58Hv/ChN78hPT5+ArcgX8B3G9cKMnj33zaMQwL9V
	9P3iFLngvJMBrhRHLWVoLdjLu/sis/iJMLA99C7cE4avWysSccyO50vo2Nwww7Zu+aMt/zvH337
	kc6vdcpndiSR+CY88XMpzpEep6Lv2/pwu4FUjsJXgHwdgc7cnQv3H9Or6mQ1U4vfPHzyDowkz3D
	ScbDzBQwBpXDtnPJR0uu1GUukpKMqyOSqVn4qc89+R0YPfTrSYQY9oj7iGlnrqAFVvSzJWT6ajX
	I2APqAox9Ccs/LkjKP8nq1hFJ38wLuEE6RsTv4SyNMC1x6h4sJ7NjOD8TLxcxoSlXIW5e7t5Rls
	qE40wr7yDwC1NzgiihP1eVvZxBd0JMgIqIJhaLAewCaYNT+fLgDra3abCLrUQRfKooUeGCE7clS
	GQdlA==
X-Received: by 2002:a05:690e:1189:b0:680:b867:8068 with SMTP id
 956f58d0204a3-680cfac53e7mr1941787d50.108.1797627419957; Fri, 18 Dec 2026
 12:56:59 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218201927.1956829-1-christian.sagstetter@gmail.com>
In-Reply-To: <20261218201927.1956829-1-christian.sagstetter@gmail.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Fri, 18 Dec 2026 15:56:48 -0500
X-Gm-Features: Aa3M54rFxAz766GvZ-RbYlEb590jrftBMBrcfC8Nt6OR2sWs7p9f2DSSuOHxemo
Message-ID: <CABBYNZKz5Y12O2TCSz0EfSTGV9qA0YixbpF+KGxNvL73GMvKeg@mail.gmail.com>
Subject: Re: [RFC net-next v2 0/5] net: Typed peek and pull of linear skb headers
To: Christian Sagstetter <christian.sagstetter@gmail.com>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, David Heidelberg <david@ixit.cz>, 
	oe-linux-nfc@lists.linux.dev, Marcel Holtmann <marcel@holtmann.org>, 
	linux-bluetooth@vger.kernel.org, Kees Cook <kees@kernel.org>, 
	linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Fri, Dec 18, 2026 at 3:19=E2=80=AFPM Christian Sagstetter
<christian.sagstetter@gmail.com> wrote:
>
> Kees suggested adding a typed pull alongside the peek, with Bluetooth
> as the first user [1]. Both helpers derive the size and pointer type
> from one expression, as proposed in KSPP #140 [2].
>
> The NCI receive path can inspect a notification header with
>
>         ntf =3D skb_peek_linear_obj(skb, *ntf);
>
> and the Bluetooth HCI receive path can consume a data header with
>
>         hdr =3D skb_pull_linear_obj(skb, *hdr);
>
> Both return NULL and leave the skb unchanged if the complete object
> is unavailable in the linear head. A successful pull returns the
> original address and advances skb->data by sizeof(*hdr).
>
> The existing skb_pull_data() takes a byte count and checks skb->len.
> Patch 1 checks skb_headlen() there so that both the byte-count and
> typed interfaces enforce the same bound. Is that the right place for
> the check, and should that change go through net separately?
>
> Changes since v1 [4]
>
> - Add skb_pull_linear_obj() and use it for Bluetooth ACL, SCO and ISO
>   headers, as suggested by Kees.
> - Rename skb_peek_data() to skb_peek_linear_obj() to make the linear
>   restriction explicit after feedback from Sashiko [3]. Document how
>   callers can handle split headers.
> - Check the linear length in skb_pull_data() and extend the KUnit case
>   to cover the return value and skb state after a pull.
> - Rebase on net-next db491aea7cb9.
>
> All 32 net_core KUnit tests and all eight virtual NCI selftests passed
> on x86-64 User-Mode Linux. A virtual HCI controller exercised each
> receive handler with a one-byte-short and an exact-size header. Each
> handler rejected the short packet and decoded the expected handle
> from the complete header.
>
> With GCC 16.2 on UML, the .text of hci_core.o matched the explicit
> skb_pull_data(skb, sizeof(*hdr)) calls byte for byte. The same held
> for ntf.o compared with explicit skb_pointer_if_linear() calls. The
> comparison covers only the wrappers.
>
> The four affected objects built with W=3D1 on x86-64 under both
> allmodconfig and allyesconfig.
>
> I asked OpenAI Codex to extend the KSPP #140 RFC following Kees's
> review. It drafted the code, tests, documentation, changelogs and
> cover letter and ran the checks above.
>
> [1] https://lore.kernel.org/netdev/1797527797.ba561d51f620b906@kernel.org=
/
> [2] https://github.com/KSPP/linux/issues/140
> [3] https://sashiko.dev/#/patchset/20261217171114.1457818-1-christian.sag=
stetter%40gmail.com
> [4] https://lore.kernel.org/netdev/20261217171114.1457818-1-christian.sag=
stetter@gmail.com/
>
> Christian Sagstetter (5):
>   net: skbuff: Check the linear length in skb_pull_data()
>   net: skbuff: Add typed helpers to peek and pull linear objects
>   net: test: Check typed skb access at the linear data boundary
>   NFC: nci: Use skb_peek_linear_obj() for notification headers
>   Bluetooth: hci_core: Use skb_pull_linear_obj() for data headers
>
>  include/linux/skbuff.h   | 30 +++++++++++++++++++++++++
>  net/bluetooth/hci_core.c |  6 ++---
>  net/core/net_test.c      | 47 ++++++++++++++++++++++++++++++++++++++++
>  net/core/skbuff.c        | 12 +++++-----
>  net/nfc/nci/ntf.c        | 20 +++++++----------
>  5 files changed, 94 insertions(+), 21 deletions(-)
>
> base-commit: db491aea7cb921dce7a66e8442d50840eca041c9
> --
> 2.53.0

Looks like there is already something similar sent as an RFC.

--=20
Luiz Augusto von Dentz
