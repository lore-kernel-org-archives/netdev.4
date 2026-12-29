Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798586392;
	b=UG/NdUoQDoMfgHY/cZJlUXwkrrlJpB4CNm39dTEAaNW+7qpRfHl63Mye+dr5aRFts0nk
	 /9bIOZGw/JehDJD2vrNHnGP+lBONnn//z/BZ9Fy+35ydFgCQfacEDmNDq3L31KlNfgeG+
	 xDlmEdSfLtSiQ29WtC56cusEeFJfuu9vuSgiWmM0XVFeK5SVmOYxB+QNI/am88VL09yaF
	 4frIn8benHpcSYp6hu7XzZVzc05nQvDv74d4QIA2/0PBsGxzcwYMm2FzIcgE7VdUDNbXm
	 PdftY+Yorf33vlVJZzCdrse9E+acWtlyVDPjOeGheaG8mZeqh3m7RiMYDkbXGk+/BTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798586392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Qn4iwlILvshkn2NJgvUlQPt7vVk78PFbAq4IT7cQU8Q=;
	b=QLi87D/heDP6T3si2LHeZz3AfjV/cHocsnu2MwJmQ6LCtrayQ6o3u4RDs4EZfm/Huifv
	 YmT57AzeFrm3SGu001MxI2U5pNy3+TTHW3B+BmLE8o4AbOFYTliTktsUBxqXF7+hWdemv
	 xvluLvOyyDlpGQmQqBHGTeGovwFF9hQq8NjvwZHgQ8KfDDqJXHtR/Hxq+VV2V3LZ1ZArB
	 41GQ6WLdxMIW2qYi23RA/R/Yk9GZKo7K6WUHp8vNl/8vakORKWuyWF7zYOfeC005GFg4U
	 x80HPdx/Eq11AW6z2H2687Bojx856fHCAXVoZpDVDNkf6s74nw/PALvkXKPJjyZLfqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WIZocJHQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 920AE606A682
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 23:19:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 920AE606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WIZocJHQ
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso4058672f8f.2
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 15:19:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798586391; cv=none;
        d=google.com; s=arc-20260327;
        b=S0W/CrcDT+RtSuRnrMMSX3DA0pV+4pITsEBs0EbEQsfkb0P6tIiMVpnrxCFKH/axcn
         KvFHJJ6r/0gnQxJV7z8fQBEEd+ntCG+G5JpAojepNUGGyW0O6dL5SA6gA5n37Rzcx088
         WA669qAKUcJi+515aajmU9Xr13d6IeDtlYtWv98Bu/C5RkJP2JE2wtkadfHfTmHx5BeZ
         DPh/yI6qaS+aKADS9ZG7jiEi7mae+u9O5QtaWODO2V+8Cle00+ulKA9sxxrdJeRo1NRf
         XLYM0W3enaqgkfA5KuF33TD5WBsK8fDq16ujFn5tWb3ELF6e8TGidpb/XeUDw7mPBvCd
         tOLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Qn4iwlILvshkn2NJgvUlQPt7vVk78PFbAq4IT7cQU8Q=;
        fh=yhzp3xE1sdz26j1esmXzp5TBXI4Re4bsnYWBmCA15rw=;
        b=BYOp37/LmvT5mmWuTYQNwmVrOdotK5LgSDuhaqrrtIKOQSG8pYlvry8WNCeFQ4mwxN
         CbQrPiUBiEH1MOxZVRKuI9oyEb4M0UYLrp0xee3+BvBVieobws6YiCN/TTkrq/M8Jq/h
         d1Bqfpu4E8MUZw79B52oP9t96q0hcmPUcjFdDWU2RsovF/vSicU10Zxe+ypVfl86I7dd
         VIDJopFBr+KFfzD0QFB1Fn+2Mrn16rruBR7mW4zdl9osHxBphFuIoVjEcCct2/nfpKR4
         JBVRv9BCxSgH9EDfDi/7O+FK/m08ouMw9A/m2oaiMZcxkhH5ABsfakKxjd+IWl82EW4x
         wAdQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798586391; x=1799191191; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Qn4iwlILvshkn2NJgvUlQPt7vVk78PFbAq4IT7cQU8Q=;
        b=WIZocJHQSywIpESptrymTp9jsK9Krnkg/UEpd0WaFdHnmlfGgjiRm0+wF8hphpYuWw
         +1mdlJia/TuRDV2x1aOa+h4iEOTug1FAI6Qr6bIcQsVM5mMS7ZkgmP/qPsTbnXQOLPKd
         e/JyR9Oe8tfvjUBJholNuOUmbUb3QrI38HgkKpSG1zRqxkBQIZRF8xseBxj0yRExyWTa
         ve2+2uO6oZ0gdyqw9LZm64ykJl8vwV1qW07mBoY/PTwtWfWHizQGFAr0NARsvWSDyq4m
         9/vgy5lt6bj4xxUasggFJ7MYhlyRJAkrb6kUOIKrzWh8NikNUkW/bTzMyzKHV7uCElKz
         rn6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798586391; x=1799191191;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qn4iwlILvshkn2NJgvUlQPt7vVk78PFbAq4IT7cQU8Q=;
        b=v+ha9lExucmrosW7moA0Q89mCbVnFpH3k1/y420Pfnua5D2lg4BT92Riddeduvbu3l
         Whu7o2wMREshbAFFJG6pHm5L5I8vEoKBLbrCMZ8TpoEZz8H51gaQK5/qvBjJgC3PsEJe
         EXva+U+2hSk+83JM4QoVapq7qSBRTXzyRRcyJIWxTIO1z56TN9zrNM8ONEb3Sl6GDXh/
         HbmJlQCt8FzNbe0DmY/xouMZVBrcTzxnccD2jwNRa5lgP9Et+VLcfPoWXE/mhQJZqhSB
         qWDjfZl8jAr2/qUQ5apzbGNSKJ0IjGaDSAykDE9HGJy2FbbIEEOYHHuDa3J4EZpDsJ+X
         1s/g==
X-Forwarded-Encrypted: i=1; AL+hErGdRBslojjKm/aD8H22TimUsANeVJPdZ8k9+hTIbD8luPsV4uDELqyMnZvaVcjQ8XIySKLPn48=@vger.kernel.org
X-Gm-Message-State: AB4q+uHlSGrKBsr7DOihAxSfWxGmAQU6LYzwv1Kq4PhyNKnqJeGrlUwB
	iA8h7XUtk189W29Z+GUy4BQgKgxec5yhRD7siepnUpJgC2h0c/TAnh95wk1XAzOxZY4GKTGzzv8
	op3mcvQeBdh+5MOnJ+PUtu6oKkebiXVo=
X-Gm-Gg: AZFdTZcrsgUHJidKphFzr/MIl3dsLyMPM3+a3yiBNL+vDecczyDHDA8pvOdIxOirs3n
	2GNHrJszTEFz+Y/bSWui2WtjA7MkTsfyEIjyi7DyFEi3oxpG6yV83nIkEBuZohUDnmsIgQdFL25
	TRDEHErlm8ZXDX9n/KW4iTNStg8VJZTucHZuFgRx9btsNWRgLa4gIYv9TRIVuMSK7aV0a2MyzBO
	NTGDB/ardXb9hwUoXJsi2/IaqFr5pR2Rv27DTo7nEBCscHX9ZmFluOxDZmrV8RjNz4TvtxDoV6R
	7v6bUpmho4Gcskiq+UiOa0LswcJQfbI2Df3QrO7wyMezLrbxkiO3cd/kcbYb654tWfaq6r9q0yD
	BcARTz4Ee0gzBzeRhmavtrp1pE0gjAgDkkj1kjaz5I9K6H4lRhcvItg8OtwHPL7alci+Dkl/spV
	JeMQkSV0Sp6lX7NwoSUveJaaV3SQwev/+/iLJU
X-Received: by 2002:a5d:5f56:0:b0:4f1:5523:1c3c with SMTP id
 ffacd0b85a97d-4f155231f33mr32161834f8f.53.1798586390754; Tue, 29 Dec 2026
 15:19:50 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-wpan-v3-0-dd4004475a78@gmail.com> <20261228170358.1d82cfd2@kernel.org>
In-Reply-To: <20261228170358.1d82cfd2@kernel.org>
From: Wong Steve <shyckless@gmail.com>
Date: Wed, 30 Dec 2026 07:19:38 +0800
X-Gm-Features: Aa3M54rtN5979cFC_FpnloNgPIyq2O8KOWUIaBoiE4zwt5n3K-Ftb7WVGE4uzBg
Message-ID: <CA+X8Sdi4RCei3c1Ckn+9QTWkuM+0qZyvVP4Dg_YX1Sf=1A0KQw@mail.gmail.com>
Subject: Re: [PATCH wpan v3 0/2] mac802154: Keep starting and stopping the
 device balanced
To: Jakub Kicinski <kuba@kernel.org>
Cc: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>, miquel.raynal@bootlin.com, 
	alex.aring@gmail.com, davem@davemloft.net, linux-wpan@vger.kernel.org, 
	michael.hennerich@analog.com, linux-kernel@vger.kernel.org, pabeni@redhat.com, 
	horms@kernel.org, edumazet@kernel.org, netdev@vger.kernel.org, 
	andrew+netdev@lunn.ch
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jakub,

  Yes, the one on patch 1 is right: with only the check in drv_stop(), an
  abort during a scan can now start the device twice, which is worse than
  before. Please don't apply v3, including patch 1, which has Miquel's
  Reviewed-by.

  I'll send a v4 with a different approach: the scan worker takes the RTNL
  for drv_stop() as well, drops it for synchronize_net(), and checks the
  state again after taking it back. Patch 2 is dropped.

  Miquel, sorry for the time you spent on v3.

  Thanks,
  Suyuan

Jakub Kicinski <kuba@kernel.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=8829=E6=97=
=A5=E5=91=A8=E4=BA=8C 09:04=E5=86=99=E9=81=93=EF=BC=9A
>
> On Thu, 17 Dec 2026 18:34:22 +0000 Suyuan Wang via B4 Relay wrote:
> > Several drivers enable their interrupt in start() and disable it in
> > stop(). mac802154 does not always call the two in pairs, and then the
> > interrupt stays disabled or is enabled twice:
>
> At least some of the Sashiko findings look real
> --
> pw-bot: cr
