Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797482358;
	b=Q7WrXNyaMLFj/YaCXsdt23VzpMwyxMEfPTzjsBul+uQsxVU5uUUzn0R+93Hn3WkEgHgy
	 q7/JsQieh++kE0k9/bT3AMH/jKeUxRslAGV3i4dmFhyW9gDlNaSmdX26EX5koABaz1R7P
	 l5e5zjluCNBLdyrUOUwvIWH9rsT0S16jYtwTACaow2XOc/U5WbdAlrSVccf/5Tf3oK6W/
	 fSXPFIOsIqtDUgUMpLW9wPq7lRUm4iICikuoU71WASVoa8OrFrkt8CZuVZIexOe4Us2SV
	 m6cYXJZUnhRe1FZg1kjpo0LfGgzGAxQuW/9cDXk86vxjVTFrALo8AS0mKQFKUkPXxcw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797482358;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:In-Reply-To:
	 References:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=M24hkK1bytxWg9FkQg3LFnIb8bcBpO4LKoaTqaujndU=;
	b=4yS0wNGmLRJV6gGkZqRH0h9Ypopv4dkTlA6oxjLqL/AnFotxTP8H2TTs1gT4QYB3aWAA
	 bFSx9JTBd0Lm+0lxjt+G0wVj+mEcEaiyb0EHTwEu5mThWKp5emS/iqrCkbFOcB66IU7mU
	 FKZ+ClpMR6kubfkgr2PMskwCjJN3K2To5nUh7jEGFr4kWuAyjZ8hGPYqfRE2hxMLNFwB8
	 M3tXVonE9Zj+lBNvp5mz5iXKMPqnyVooCwLveXmstFcuM+GT9GGpBrtWqYCEyJuZhc7ho
	 ccmpILYR+j+oyxSlnZhgupGpfOGQ5AvbPf7YgmTbl8guT8OVZcgbu3qwDOk5sQsI0wA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HJ2eoAjM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67C5B606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 04:39:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67C5B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HJ2eoAjM
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so351724c88.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 20:39:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797482357; cv=none;
        d=google.com; s=arc-20260327;
        b=sn0CyyaxIJWRsw/b3zeMo0YtcCTeXn8z8EEHqADX1Yq4pgmTNgUPcasF52HjPeuPnT
         1vOAidD8KUFwZ8QdJFbo/IrDGdRZUeTv0qHvscmEJaS6Sn77ScijlvR4kcjRaziWi54F
         onp8pgzBgq2R/1zC1rHY13asJjdz0oIqYSiMSZS6GNr2DTdDkY1jolFTIfOK/vny86lA
         4VvE1crRxHqFpB97h/SzhZjsrwvGmzsrylNAfrE3MSWQoSnW00g07IGPW5er/tHtfiRF
         CWpUyN9UWLAmDdMo0wHFlnd7clx65REpVae9xObhf5H2u2c+oS/0EsuLVx4wO6PvrELJ
         WAdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:mime-version:references:in-reply-to:from
         :dkim-signature;
        bh=M24hkK1bytxWg9FkQg3LFnIb8bcBpO4LKoaTqaujndU=;
        fh=aDUZZ9N6NPmO6DMPx8G1ADwl9DVnQFUvUJ2oivftvxg=;
        b=E22kgQVkMLXKBz+XlgRFcsW9WkUugxTQDe2N/y9bkt2ITjMGrfDcZOB5ASyTEwlXmN
         lAc2fbMkSfORZvFw5twXppryvko8O0dk7Kmw2DxMp7v5A8WyXAaZ6qwxjsqaMDTkwMYa
         texDeiNVXbPbh7oGBV0INN00kNEVXytrNI3sI8ADs3LCdyxentDQ2lzE1tp9jCHqMuA3
         TkE09gqtuEdZbvcAwI4RXhc8VeCOtpU+sSyGnMtiJBGtau30bM1mOrrDRaNH2TghwuvX
         CrbXFLnbM5auHM8xWay5zrj7TT15QS+xF0E338n1Ln2WNKEsbx6UT+kqDVtL15ipx6KY
         HhUQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797482357; x=1798087157; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M24hkK1bytxWg9FkQg3LFnIb8bcBpO4LKoaTqaujndU=;
        b=HJ2eoAjMi//d9kG+ktDZOaT9Q3U6Lu8hQgG0juh8Q8tbLMHIlRQee2fgvIACkwa4VM
         YSn5+z5uPcDoy7fKD7jKBM1VVl/YWQB8iKqBDQFdXyPGFfMygqJ3bHWmAb4h+95RQWAK
         EoqnBgQZQJXFOSJE7mA7Nlt/6P8Ii2teZ3jI58XZ8ldB/mLSmY/urBAr2zW7dDeY72Yd
         0l4dfGJ5UyT3lZPl49uCnRf+E2/inF/nKOn3a5dczMg5QSLkqV70pTkFWEqsgIOaWlUG
         +jWsE6gqrgBvuH5MoKiV8diqeVQaU5VHYfIWtvKJILapvUkwDXAlanceDlFst+htbFKq
         N8Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797482357; x=1798087157;
        h=content-type:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M24hkK1bytxWg9FkQg3LFnIb8bcBpO4LKoaTqaujndU=;
        b=ZqHWZnbGUdoTaX9kLJiif3pX7Ts+RmhCGp41jMlkkhvuML+VFxtQih9DhZzRGkZpX5
         vJZbwTg121DfkSvVrdy5JQyzM4kOBf9U23YsKQWyggwEqbf5vwYw9TjKNIVQkQfvX2p9
         Idp+TR+a07StmOFamnXMxZgLl80PRFWQ/xCxwHOVxs/1yulYPWxme8km3jdN8ALmuOyq
         aXcQ2srhNMwmOoVkwVY26aYyayrqYf3LPbjnFbD5HdAy3nkPRNH8IMr9IhCKd/ywKify
         urzngrklDlpblNacYuvsAuKdcpvKoYRXnq9no7f1jKxDmfXUYjvtZwFCKKuNWEGhnQcE
         5epQ==
X-Gm-Message-State: AB4q+uFgHTGRMVn4xDFLXrTsF/7KdAsV21WAvoSwRhR5FDorvg3Ne6tp
	AV/8n0rI70qAwxOngIn6FlSIClRZsOk9TVx405L7BoUkGjA3DGoHMnLCEdOKukUxWgKTZ2wS1FW
	MMgkxJB1iM+rhMSI6n6tyYz4t3LlLAvW4vf8Hwho=
X-Gm-Gg: AZFdTZfFfdTG2vbHMNW5BwEBe57XiCxucTWu+EFLlH26wvBsQ2eWChOMQ6fuH/DJLBV
	Opn1qtQA0/E+NUtIjkALq2RL75d8leQsedahhNt6bQmwyzJkC22uItLVLfksLi4Zx3HKidQTCFp
	76adU1ruedME4Zc/h9OF4V7Ht4a62+tRMWUEzrVUXDSENMk9D5d6ZMi5L8eGFwwXiYgvqtQrHjw
	7A5ESKnx+5M5N94FTAEmd7JkJ/v7hckgaG5KoJjSI2i7YmBXD4NCwDMJ70rPk0iRcQntGAncLnL
	udDrihNy+/xN7Gy4U20hDgWicAPtBnwMD/eNWwQRv7gMreFK5lKzWzrVXF3c+X5VNJgBUJF5RgO
	V/TxoL6pz3wtyF7+n79t4ausglFPTHkzfaJpLisnezoEPiCoqRFPN9JBK6OL7zsSWSdcsXdxkwc
	I2ia2+
X-Received: by 2002:a05:701a:6949:20b0:1b7:796b:290a with SMTP id
 a92af1059eb24-1bc038ecf9fmr571797c88.1.1797482357275; Wed, 16 Dec 2026
 20:39:17 -0800 (PST)
Received: from 407408718192 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 16 Dec 2026 23:39:16 -0500
From: Uphold Justice <justiceupholdyqm@gmail.com>
In-Reply-To: <179747583305.3147.18203737847197470434@kernel.org>
References: <179747495597.32772.1155783845574929096@gmail.com> <179747583305.3147.18203737847197470434@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 23:39:16 -0500
X-Gm-Features: Aa3M54p5Txuox9NsB3QFacGXvNbhh4c6Q-yzwkMfIydmKWmW3AEsq9g4uJf1HD0
Message-ID: <CA+TLk-6DbysvgPykrrn8eYc91suVER6NTbqPY=qwdvkXi1jVqg@mail.gmail.com>
Subject: Re: [PATCH net] cxgb4: bound the ETHTOOL_GRXCLSRLALL filter walk
To: netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

Thanks for the review. Both Medium points are legitimate; I will send a
v2 with the following changes.

1) Error propagation. The loop will skip only -ENOENT (an empty bitmap
   slot) and return any other error:

       ret = cxgb4_ntuple_get_filter(dev, info, index);
       if (!ret)
           rules[count++] = index;
       else if (ret != -ENOENT)
           return ret;

   This covers -EAGAIN when CXGB4_FULL_INIT_DONE has been cleared, so the
   call no longer returns a successful empty list that disagrees with
   ETHTOOL_GRXCLSRLCNT.

2) Truncation. v2 will fail with -EMSGSIZE when the caller's buffer is
   too small, before writing the count back:

       if (adap->ethtool_filters->port[pi->port_id].in_use > info->rule_cnt)
           return -EMSGSIZE;

   This follows the uAPI wording quoted in the review: a short buffer can
   then be told apart from a complete list.

On the High pre-existing issue: the cxgb4_ntuple_get_filter() race with
filter teardown (clear_all_filters() without RTNL) exists before this
patch, and the bounded walk does not widen it. Fixing the filter lifetime
is a separate change; I will note it in the v2 cover letter rather than
mixing it into this fix.

On the identity mismatch: the From header is rewritten by the sending
mail account, which produced the different name and address. v2 will use
one identity for both From and Signed-off-by.

pw-bot: cr

Thanks,
Hanyang Zhou
