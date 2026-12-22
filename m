Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797959435;
	b=3ymvrSadwssaaxxFvJBS1e0ZlmmyH2D4wJx+h620B3qVWp+k0nW9KB7LNW1acSnfRgOs
	 2z8jjKyBjjhukEc0By6+jRAcSn0z9dQV8AOCwEZIV59WWke0yJlwX6wNKcwI5g9EgRi0T
	 PMeDeobHbymoOPsilxnLyXzZvdwPqb3KIAx8S4mlzysgYDBNIQpKAXyOo1CTESqUvvxyr
	 +FoW1ebcQiEJO+mc2eWC1bCgUp/L+Z3UEbbgSFRcYMQ/rawHfcclX/6CxxYqpDAda+JbV
	 2Jt2QvRL3UYSc/1KhnocqC3Mspg9/8iByiPu34SEknXi6IFjqtY9ddWNdF6UqseIHzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797959435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=LVQS9KmaAka9JepfinFr2UUOCJUXt54wRkOIGsvkPlU=;
	b=jJozHfYa29sws89ddwZ6+09uIR9f51vxUFrDGgrnYzHj6C/3M0EfoeGTQQqr+yoe/GDA
	 GlJHymxHK0sFWMuzIT96+CQn5GZJxAOSNt3Z62kXMueg76qCaLtx5krs8yaKSYJRG/l7V
	 sce8z11G3eSd0GzMn6eGgygarLUDcR6981RVqEUjOuKTITze5+/CRDRuQGfFrDNnnMLaJ
	 4a9JnqelLiKwYGJqyTETtVKcM+9t4BzdV2w2yV35xML6e9k5Z5nSgu3tjwBv0M0jYCxec
	 5fYE84PnJHhIz1yi3q2hHvynBxugl13+qO4kA+WHzNA00lSLuxToc32X1uc375oJrfA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h1mJVJyG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 362DC606A33E
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 17:10:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 362DC606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h1mJVJyG
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c598e30a5a8so155680066b.2
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 09:10:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797959434; cv=none;
        d=google.com; s=arc-20260327;
        b=fZvNxXZRavuAHezt21ILd5snhXYPwP8BPP05qNvlU7mdpDdbaPdvbvAlklBS2NBKSD
         cDtkQB7808hTILocFueY/4eAsO2YGDtXz8BONvIEdlc9fLjeXjkPbFmA4ISNmhlONJIg
         fGq3xsH0DzorxDWAAs7eYtYoqW1GQ9tBPHimugk66souE0FJNG7ATHmhgDo6G16FuaNG
         BKMUJtbEgKEBEfsC5lSaySqiBA6yFeuzNqrByJ1yYLCo77t5VAwELpyfr6AlYXt1vrEP
         d0nDhzcXapShHlTw9JRqzpM5yXkH8EoX9RKo5/z7iPYwG1yg/wbWYxifi/L6QKU6uodH
         jzJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LVQS9KmaAka9JepfinFr2UUOCJUXt54wRkOIGsvkPlU=;
        fh=iUHquQcFW+3nYYV+yroaA+jr9Py5dIj/S2AsfURbIRI=;
        b=g/UJMg3DLws9Otk8yFReqmUAOJRA1zli7cARCEqcofJcXkcdVCYgfv9vspIFeyraJ5
         F1TmC3o6QpnZ26PiC8rmK4usu8JFttrkE8TetCeYZznqzB72SGZ1tE/XYvy+OO+utUyY
         Zxxkn1YTTZLini2Vs9+70H6JBCDytx1Jowb79xmfu5CY/pgGfj4rYeLu+oBjBdAbJzEP
         vmDOuAuydX2Eb59E3jIykRnvqg32lzcnCDWLC47Gf07a5KciOWK7LDwYBtFgqW5X8D3R
         YtqbBJp9S722e0krdnVqTFhEObfvWXeSbUHW5DDcLLT/UtlcDsks8SyQvIy6SQnd69Gj
         et9g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797959434; x=1798564234; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LVQS9KmaAka9JepfinFr2UUOCJUXt54wRkOIGsvkPlU=;
        b=h1mJVJyGN7Jv9+yopc/u1VXiEa+NwVRopXxYyv82wFClRYDUAYIMjC7uiZv0gs4/aj
         tObps5eys/B5G+HIDP4x4sXzD43SUZdeJEfsCpzdKG1csK4ytu/oN7VMqyX54zhKf0KH
         edbks2ouqGqS6/bJEMPMjL+ku3J8zaFJaBFeCwVSddYIoIZ3/UxeysLRGe2oPKeqmUm1
         E7RMOUxWdjWPYVb1oppbHfKENyiA490LaYG3rW7SzemDnQenu788k3APejlQzFjJWmK+
         GafX7aP0AWZZ89spawI11P34jgSeboK25y1dnrBa1fTUqU4GM7YoZu0m4tWQ42Tzp7Of
         VQGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797959434; x=1798564234;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LVQS9KmaAka9JepfinFr2UUOCJUXt54wRkOIGsvkPlU=;
        b=W7TPjh7aG/eAXtBaMVoEseogS6Bn79VuVBLyfrqDiaols6Guas6MU9AXIE7xGy1SRv
         JVYYx5CBhCbHzX3SoWdozLnfrfI+8rg7WFso0lrASqD49hpI4wNq8Rzu8JZZLdk29CM+
         8GFhkqBGSuuLWB5veVsHjf+YqULSqQbJ+NV4l1++WXLqOUsN6c94Hg7mYkbiYd/zUSd6
         liFN07lOcZ8BF09wY5wJILVifCd3IeZQA1f8NCgA/ZPiXkUHvcdu4pgs0dEguCWci9pP
         N/rwnGrsYRTWMXUgCB2XITg57iGsLaIAYHEQWaR0gVQAs2qcri1O2d8quoHM4E5J/GCT
         4GXA==
X-Forwarded-Encrypted: i=1; AL+hErHexSPV2Liy2+fWiRYZo+2o0LRqacxdSbEvkDeAGOTpr3h1VZvyb0qmyKczwphegUc/3Y0sAfc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFg03mPjsOacRtxJGonz057C6EtmsQXmIsf7J+mC3U/nxbVG8RG
	O/AuF37r0ThOsM7ZuahR1r49lbeqBUfAOa08kgtb6fCD38rzZ979MFAigVd1JGC7ZFTlrgSg4Pi
	lqp3qAE2oYgVTQwSlFo7n7FOG0DysJo4=
X-Gm-Gg: AZFdTZfJ5yqVRCfMDsUfMI3BRLqRO8W3yMm9jv0JFdhwvqPfEw9WM9IvxW7K1y4RpPO
	smck1qupoP9rrSmEDJaKRBilvjiYjAhw1JxoRFlljyKOhs+Ald587Ywm5BPI/5T9+cNccZnWuUn
	GLvcF2MYPa969vFuniLSxC+Id623yoPYPRBFtl3hGyQjQw2Gq0K6Q4NNQULX+jyFX5jSClXL7Lb
	V6GTTm4dI6/2ZPACb4u40MoTgpBC4dgICU9Vv4QZE79T55lotalT4aRvUB8DD6PYrPnYw7aBjxe
	46MlscqMZxyl9WjDiP8trKZxBzBkBtQlyMUkVblcc5nbgb+ezCZjs8ZLHUawQBqBoX5T5LxiSvj
	0FpQqdFaBpsxqTwifLacyG1ZsNT3SxQmjmHWTD1HkFkJ+CNoaj2rDic8BmtsAaxaQ0iuQjULcOG
	c=
X-Received: by 2002:a17:907:180a:b0:c33:ca5e:8ddb with SMTP id
 a640c23a62f3a-c59ea81b8admr187762666b.28.1797959433406; Tue, 22 Dec 2026
 09:10:33 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222085857.14297-1-d0b34y@gmail.com> <179793035098.3287.14667147183056545177@kernel.org>
 <198ff4d2-48d8-49e6-a25a-19e229668a75@ieee.org>
In-Reply-To: <198ff4d2-48d8-49e6-a25a-19e229668a75@ieee.org>
From: DeeBumG <d0b34y@gmail.com>
Date: Tue, 22 Dec 2026 09:10:22 -0800
X-Gm-Features: Aa3M54pUSsurJ_aWpK7ij-GRbR3B2ls_Tm9CULp7eQsh4s2O2woEgaoMyjdZNbo
Message-ID: <CAJ56KKi8sCb+=6Qo5+aC4BfTri6v0FBfjZEbuY_u+GjohKXEjw@mail.gmail.com>
Subject: Re: [PATCH net] net: ipa: Fix programming of QSB_MAX_READS
To: Alex Elder <elder@ieee.org>
Cc: netdev-bot+sinfo@kernel.org, elder@kernel.org, netdev@vger.kernel.org, 
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On 12/22/26, Alex Elder wrote:
> Do you have no other (Western) name?  The e-mail "d0b34y"
> and the name "deebumg" aren't really similar and neither really
> identifies who you are.

[Resending in plain text, apologies for the duplicate.]

Hi Alex,

Thank you for the review!

If possible, I would prefer to keep using "deebumg", as it is my
public identity across my open-source and security work. My GitHub
profile has been public for a few years, and I just made this e-mail
address public there so the two can be matched:

https://github.com/deebumg

Best,
deebumg


On Tue, Dec 22, 2026 at 5:36=E2=80=AFAM Alex Elder <elder@ieee.org> wrote:
>
> On 12/22/26 3:05 AM, netdev-bot+sinfo@kernel.org wrote:
> > Hi!
> >
> > This is an automated message. This series looks like a fix, but its
> > commit messages seem to be missing some information:
> >
> >   - Whether the issue was actually triggered, or is only theoretical
> >     (e.g. found by LLM and not proven at runtime). If it was triggered
> >     please include the symptoms, like the stack trace or kernel message=
s.
>
> This is not a fully correct report.  The original message says this:
>
>  > The bug was found while reviewing output of a static analysis tool.
>  > An AI assistant was used to verify the bug and format the report.
>
> It was not proven at runtime, but reviewing the "Fixes" tag
> commit shows (by inspection) that the error was introduced there.
>
>                                         -Alex
>
> > Please do not repost the series just to address the above. Instead,
> > reply to this email with the missing information, so that reviewers
> > can take it into account.
> >
> > *IMPORTANT*: If you do repost (for other reasons) - please include
> > the relevant info in the cover letter or commit messages.
>
