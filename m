Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.38
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798010579;
	b=M3Jf0DPr9t34GIU788RI0sx/O71NnKkCnbA1vcgmjpGL01oIzt8x+HgYcMtZZhhdh9Hg
	 tgHICLYRB3RXPXFPXSqsfjnb9vceOmwJmZPnNl3LjAdQLzZvwZT//7WOyZaVd9bPP5WMS
	 G4zpCM/CxX8y0yboLehM9xmB0bOoKB7ilFm+ea66zqxP4qDTqmGjl1FLj4tV6sRcy2Ebh
	 fxWvTNA9rabV3BftFwHqC4f5CzqbhBHZgVpQqFFAOHzdpDtZTwCbvlGGAUC7sJHPR0TE8
	 fdbjl3vPKfFHGy8cmv1c/pc+bNrta4zz8EI5Os66JpoWQefaIdlbKxCZQttIjqthVZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798010579;
	h=DMARC-Filter:DKIM-Signature:X-Original-From:Received:User-Agent:
	 Subject:Date:Message-Id:Content-Transfer-Encoding:References:From:
	 Mime-Version:X-Lms-Return-Path:To:In-Reply-To:Content-Type;
	bh=M41i5aZDBZORGmZqpqIUkyW0+rVCbmK/5GRCK3U1D/I=;
	b=ZLWmkQmgID6bRrBa8hCHhjhDa9xZ0XEqa0eoyhakoHoIYztkUOy1d/mItHooMnDONzUM
	 LIA3I6uhdEixiP9QWWf+UWB6zouyVavedCPOp6AVtLqs4V4COgdTskFLxp/hm03pk1yFA
	 s6+in7hxIAzDlTw8hnHC2zurS3iZjKTQGhnN2/qmhRlNPN38+rPJB5RIG8Fp7LTl0ofBQ
	 cDmPP66fXHMmSVqMadfTrdZQI9vDCNwY+vV+v1ofCONaE6UptpRJq0mue+lofej/30lJQ
	 BIZcHkSG+L+9MDo57RvNiiGQQ57FgLMIWI3vSUwmPyCekRcaGrJk4DxPljiJTYj/KmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=yunsilicon.com;
	spf=pass smtp.mailfrom=yunsilicon.com;
	dkim=pass header.d=yunsilicon.com header.i=@yunsilicon.com header.a=rsa-sha256 header.s=feishu2403070942 header.b="VdNI/tj/";
	arc=none smtp.remote-ip=209.127.231.38
Received: from va-2-38.ptr.blmpb.com (va-2-38.ptr.blmpb.com [209.127.231.38])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D551B606A31A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 07:22:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D551B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=yunsilicon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yunsilicon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=yunsilicon.com header.i=@yunsilicon.com header.a=rsa-sha256 header.s=feishu2403070942 header.b=VdNI/tj/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=feishu2403070942; d=yunsilicon.com; t=1798010572; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=M41i5aZDBZORGmZqpqIUkyW0+rVCbmK/5GRCK3U1D/I=;
 b=VdNI/tj/ITajUHT8laRyYaeibf9fHKreorjbY9sJmnQyvGik6Ns5e8uIeenhEjI/OQaURp
 G/3by/angaHEjusOw/LWw6/b2gGMDHrKDP06peDpYl0so8wvLdpd1NnLYsaAIlj2nrxlXE
 nIF/cUICBnDurQLhWnBaHaW0L1W9/tdYMzBR3hriXHLoEutW6qZ4soQAQoMSaRvfekBfw+
 iGW2/LzioNRuuuUJO1YMTsnzrdQS9AxHb2XKZa81NAKa42jSji9tzQvzcvX2Mb8MfQP28I
 iWbMkTjbWJcVR2DEouZ40w4qim/IJd12XKH0ZJldHb9VLHweyQ7KIm+d9MwwqA==
X-Original-From: Xin Tian <tianx@yunsilicon.com>
Received: from [127.0.0.1] ([180.152.18.210]) by smtp.feishu.cn with ESMTPS; Wed, 23 Dec 2026 15:22:50 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 00/11] net/xsc: add the Yunsilicon XSC ethernet driver
Date: Wed, 23 Dec 2026 15:22:50 +0800
Message-Id: <df319d30-f311-4b23-b919-589324d7b8db@yunsilicon.com>
Content-Transfer-Encoding: quoted-printable
References: <20261208120454.692010-1-tianx@yunsilicon.com> <20261222115240.18a6c51e@kernel.org>
From: "Xin Tian" <tianx@yunsilicon.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Lms-Return-Path: <lba+26b2b76cb+12cdf2+vger.kernel.org+tianx@yunsilicon.com>
To: <netdev@vger.kernel.org>
In-Reply-To: <20261222115240.18a6c51e@kernel.org>
Content-Type: text/plain; charset=UTF-8

On 12/23/2026 3:52 AM, Jakub Kicinski wrote:
> On Tue, 08 Dec 2026 20:05:30 +0800 Xin Tian wrote:
>> This series adds a minimal ethernet-only driver for the Yunsilicon XSC
>> converged network adapter (PCI vendor 0x1f67).
> I see you're replying to sashiko..
> Please note that net-next is closed so don't post v4 until it reopens!

 =C2=A0 Understood, thanks for the heads-up.=C2=A0 Those replies were only =
to
 =C2=A0 Sashiko's review comments on v3.=C2=A0 I'll hold off posting v4 unt=
il
 =C2=A0 net-next reopens.

 =C2=A0 Thanks,
 =C2=A0 Xin
