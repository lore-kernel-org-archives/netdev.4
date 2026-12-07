Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659560;
	b=Hkim1slXIkl6I5IdeHNsIOAExz0CdDW1WxZVfN1dCgcKIlNCJbX7dfaEsXCM3qYksGdb
	 Vkj4jw/YsDq/LoxPj7uGNH9TqhD5CQf+4JvmEbbbcrzwTXaW6vr9x3QmeGdAd7bjdPlNE
	 L8VwXInrWjTTCeQqk0Onp+INo3rdefBaVqL0rhHarFikawICjeAdY4tG5PC5FxND2oD4c
	 KcAG5XC0q+Vdoyd9ROxydsPrbxQdwD0Tfd7idFXAMyNX2wlDgTyKL5xpsqRDG+Ny+0Avf
	 if3s99+Eal+hwdaMvR2mLUVL9ngpgZr5Lw26Q30/5e0O5LisBqaMHUdm8YTn+9LnC0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=fyrqRIZPhCNSdJ45WvX3JktUJ3qb2XMhIedp9ip1br4=;
	b=37A3YxoXrnwP5W2xdWmAXdkTARlhNu8A3Tp7urNVvlc4VlJtiuDMPbvkeL7372NFoONA
	 9Yc+XeZ5mJ4uZieX1TG4mumDPhDSBvwUTJRtwpTVm2cximazERe5cA/tirOKw6LLUKqEx
	 dq5dl3ZAS+/s0vaki3h0NYkyBWr5IOAykGrwYTmL7V954xicP5Wz0BHJn24K0qM2Gsly3
	 FeSW+5jGHT0wOoB44paDC6oAmlVCl9n1WEH5HVDL8SNOAQqafhioO1WJQfFxJMcdBW9SP
	 2kIZnXwDhFfFsYFulDiylM7S7puIxovu9BdlgbDUYo1gm+y1QAkV9aUxQt0VDrs48uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q7JBAvQx;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20ACE606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 16:05:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20ACE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q7JBAvQx
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so1655461a12.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 08:05:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796659559; x=1797264359; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fyrqRIZPhCNSdJ45WvX3JktUJ3qb2XMhIedp9ip1br4=;
        b=q7JBAvQxyFzenAO6n48cwGgehSk98UQbmm0Ul83BkwohXFFGVG23e2ZZO6YFALwIsw
         aFl7KhH5bw9yaLe+9Kf662VNg/F8UNFmGzCh9SxH9djYKo6biasu8DZ3i+76QIQ69E3a
         iKQ4bIJOAwfaY4AK4SKUyS0joqeFGSn2ntPPLeTfED2SUHZgHYuZl01nqDDNGmPkpqb4
         AhIqXOZIm7gGGK3lpFFgHEW3Esevl7Wut7PzNm1l6B8BvFwcP6QFsSGyMZeiCz1JBQDR
         9zMVVp+bnrfYwBNa9gJ2TZeUiEf1aJ8bW/lf0zkyfsBg5t7U3mgrT/nCCTXVALv7ZZiQ
         YXEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796659559; x=1797264359;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fyrqRIZPhCNSdJ45WvX3JktUJ3qb2XMhIedp9ip1br4=;
        b=V1Q73jVim7B69wryFolPKFqquX/WU8o58c3CMhzTLRLGXLpGkrWYRXFnvPl1ZjHxeB
         vJLte97Bn+OAhxLa29SnV7Cx710enA9nRpoPIR4uWHODzai0mPveWLCs5RRmsm6Ed2R1
         DBMrkHl4xZtlIrMwa1TAjn6y/R5Rxeyob+6vImWGg9K6GwhMmxWD9b/YtrK+GVWmg4Jy
         +GtSrmqEuDZYDrmahguCt9Ca+Owfccwg23cxcckcOWT9Nmj2VlbPj1GL/L1woKUeh2X6
         bY29DbrtNkD3HnBCcx2LgJoPJWlwQyf98lLaukrusMXPhqUffY3BClw7X2n+SPD5Ai79
         jQPg==
X-Gm-Message-State: APuU4Z9dbx1N9NJI91+CejHAnLTHCO1rsAOdD/JzoAOwMJPdzfeyWO+z
	sb1GfNcNvFNHuI4vRl0Usgkj8SQREHiwSpK1sS0gecdD7Qin+XBeruaKkBLv7s23
X-Gm-Gg: AZFdTZegEqrYgjN1uT1m9gnWKxa4wXTr0sSOyLpxuQh3jGuG+0Km4ftOYUfcnUhbsS7
	eauHkSqeoHv6S+n5d/b17RewYVUZBcxmYKMD79x7M0Jcph55S3Ctia/F2g2FGyFX3yDC6hmSGZo
	ygAt5LpO6g4I6IHva5buB61vyenUEoVeClTJ8uMuaSmrtHa6ES0YLxiGtU+c2PxXaWyAg+pDmO7
	OAH8LL1Mm2hPd1rBuU/kfypESO3tp+ofmtmdHdJTLLfyPNexkPzjcwR7SWDihAzZzrzitHPipz3
	PDePw4YBKoVBWmsef9oFRRgm39pY2k9YS8BuabTH56vi8gnyC9QnLgq8IQt0EnyKll5GQocsPxR
	ZzCG2udRWa38ZUcu48D90WbR67aSTrS0jXLuJ7CuWfpbRtezsxl1fA0j/r0XR8pMLN7zZij2qOl
	A1J3aLOQg9igBIMfTkVYXc8J5gDvJsEAy/qt9wZgg19kKRgUoYTJCNFg/Kc0I6bU9YfdCBlJMPK
	jp+0L/fBB0Ypj0hVDPrae3U+JuykhMGMUbeO9P6Pzu6rCSiwOd+f1PZzYsda/m7dVCc+41cJn/j
	pXfhQ/3aESYkNNLdLpdVkzbnFoSlIBYKvzFeSo3+NRniWncfaYiil6PwLZ3PDg==
X-Received: by 2002:a05:6300:8047:b0:3e2:90da:9594 with SMTP id adf61e73a8af0-4155f1209a3mr8580887637.9.1796659559214;
        Mon, 07 Dec 2026 08:05:59 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce123809ea1sm5555395a12.30.2026.12.07.08.05.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:05:58 -0800 (PST)
From: Alex Guo <alexguo1023@gmail.com>
To: netdev@vger.kernel.org
Cc: dqfext@gmail.com, linux-kernel@vger.kernel.org,
 linux-mediatek@lists.infradead.org
Subject: Re: [PATCH net] net: dsa: mt7530: skip multicast entries in
 mt7530_port_fdb_dump()
Date: Mon, 07 Dec 2026 16:05:54 +0000
Message-ID: <179665955424.1195946.10611261861162161717@gmail.com>
In-Reply-To: <179665763555.1182088.8020433850367911296@gmail.com>
References: <179665763555.1182088.8020433850367911296@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi,

(Resending to the lists as plain text; my earlier reply was rejected
by the lists for containing HTML. Sorry for the noise.)

Some missing information for reviewers:

- How it was found: by an LLM-based static analysis tool that starts
  from existing bug fixes and looks for other code with a similar bug
  pattern. The report was then confirmed by reading the code:
  mt7530_port_mdb_add() stores multicast groups in the same ARL table
  that mt7530_port_fdb_dump() walks, and the dump does not filter
  multicast addresses.

- Whether it was triggered: no, it has not been reproduced at runtime.
  The report is based on code inspection only.

- Testing: compile-tested only (x86_64 allmodconfig). It was not tested
  on mt7530 hardware.

Also adding DENG Qingfang, the author of the commit in the Fixes tag,
who I missed on the original submission.

Thanks,
Alex
