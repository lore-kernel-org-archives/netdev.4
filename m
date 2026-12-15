Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365164;
	b=Wr5a1OK40toCXJ1wdeAV6+z93s0peae9y2jjF7khqugtBTc71CGVTLCCrOs0SMe7E0hq
	 vXku7MXfiXrxzyRw1rteM4U7jt0n5B7u2oysl7yMk4DLNYp5Fuhv2TuefEOeRj1utnrr7
	 sgd+24vCoiZRmtDXwJJA0jSjja1Z25CRXNUdyNlLE+JtvpPZiwsVcNAYr2bC/7L3MWAcT
	 1avJiz7uH6eLg6i3H53bgEiwARqPLek3gsurv4Vnt2PPDcm+zeEEb0p9OJvG0dUGVY122
	 qNtPvCZNONbOvjmdfYAeb6VPrHzluIc0BuvOiKneQMcPZjOxpxglQ7xqWw+RTBe2JNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MsSJjAyPG3g/BRvBsDU0ienleuecM3z00kO46RJX/fQ=;
	b=CPqHbK02I55CWPj6DH/xqUtyi5w2WlWbk4WkUtp44SfWTz2ebWOLf9IeitOmSq8P/pkJ
	 8pYdAOEJSgwIqlf+lwLdprZu9UXC+MNfBbMi3yifnkB3dxwv1lCqNbgfu1YvH7kqAH4w+
	 hRun/vXTyPemo/1o7FGY3qwVAwvPGjjrw57RMyv26kVOUTQg6Tfwb3lsr1zhC/62qYTvL
	 kW+bQ2GnmrPMBuN/UMmBGSkwYqb64W5nYLRpkY4YM4H6c8CqJfdnT0OP7kOShLXTXAH4v
	 L+2fMIrYEqfPP6luhtqunet4TBHAc+cQsbAuqoN1CnRqY4xRTuUCAnfsTaIlTa7nOZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JKFrLsZV;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FC5C606A338
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 20:06:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FC5C606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JKFrLsZV
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38a3a7cb097so2210647eec.0
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 12:06:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797365164; x=1797969964; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MsSJjAyPG3g/BRvBsDU0ienleuecM3z00kO46RJX/fQ=;
        b=JKFrLsZV89rV1sSgAWTiFC/rKG3TwgwY9lkbW7PIfKPDJZMfh7O037mEkgH7oEpK9G
         ZwgmIZtopNETrccqc2QPOJYW3L8/A3npKvEEiXmFVfuQ654e8BGq2I5OU1tRYGo4ZtHd
         1uhU60aVTBabOUn5udNSHs5uxWHLoM4XL6dEYKB+PLCReOWftNO+05qPbwvmLLkrN33S
         4Q9LVbic24HnUI0nClvVQaIkZCYNizM1KoVBdEYn/GrpxXNWYddzRHy271zVH8VI3wOO
         2jYo57oM4TyrAgDYxKJOlAcVBbzIrglR1SyAAvtw6BLiyCsL+JTV919rM5/i53YOFErJ
         XlKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365164; x=1797969964;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MsSJjAyPG3g/BRvBsDU0ienleuecM3z00kO46RJX/fQ=;
        b=RjRBbP1S9uSuE4b+QxZNJlfVSRfa4wG65Kht112PMFLWX8msEq3oWTFT8yQa9uor6G
         DnJ58rPQ+Ttp8FzP+bGIhVG8c5uwoXnCIcRumA+FWnjs8bkFcgn9ALWwqZ66X6JpK1P/
         rmX/qeeGUtECmk7+mWQf3wTNZS0P1xUVuEfuFfj5rCW2ruA0PLGONZxkUB8bjiy3E2wL
         6aOHVDo4WXADFy3yDZUeWWzYdkHGraNwpsqGpCQ9rFJqGALTiKE0odvYKQ2jHA1vGTF/
         OqO3afWZbMu9QB8S2XfoKiA8PQ6KYL7ZCu66DJQYYlMGYoKvIQ6kvGrjKJpfTuk2BwAX
         EnHg==
X-Gm-Message-State: AB4q+uF5j4uq1ynoNwomL+E9hdqXIopP8PfnkQ82wtb0k1Rb0UZbYNt/
	7pwFuqZ3P3nzpp4isyMZJ107tvEc9YJzSSL+G3IBG11qQ1isxW+RKFBO7EjVMA==
X-Gm-Gg: AZFdTZeYOXKYCcodBqpTpZ//nKOA3hC10l1aM95aH9u0qmzAQ+rtLbnx8SBEuhuw0Xg
	sTvLOshkSCUW/V2HFNGOn813bQHsQ8m4hwnzyWRRX1NMVkwdFTX3pNPzqAnXOw/rhHZBy/eZ+MT
	bZYzT0zbskd+7o1wSpOo0Suke9IeHTjgAfkwHEDVxvkxFavYojbt8EjcEzjimxAlBNpYCKNBP2O
	eVEgi5lu6Swp30HlVHcd6jaX5zhYOzRa1D1KxxoSwhPksypgdvnfEgVR8dUMKlIOKOXy++fmsQt
	ONSq1FInLgc3cUmJ3SQhdSs+EcHA0gr4d1Yf/b9CZOZXATBNhcR99QnUaTvq1naEpqG4W4KndL5
	WdKUk1eLLfXjVut9nsTZri1tLvVhmkadnKEbK+2Xxl7okE3u7RHHmhVFniRPH7xaobNBcHaqKHO
	IFWXNuOwKRliGlflBxTKe6J31/VxMfsvkhomXTsRI04szRSyC01Q8ekOwwgdf5ur/TusE8+DssH
	hsOwpRa6uunA1AU/J9bF0IGTsA/xaffcRG2gkee90CKAHQXtg4H1XUrdI9C8NL1/2lsOfyxBLJT
	hgzPjVN5wVpm6CKCHnmkhwslchHY/y/xoE9QxoeOqcezGI6d7IsCu9iWYg/BOSfS6ZtXo9lvJNM
	P0uau7h6tsnTlUk3FvXYWztU7BMMpWcOCyThsUt95jIbjCg==
X-Received: by 2002:a05:7300:3081:b0:389:f0ff:7dab with SMTP id 5a478bee46e88-38a53f2d806mr670427eec.1.1797365163407;
        Tue, 15 Dec 2026 12:06:03 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:2222:bbe6:49b5:495e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a51211590sm1643921eec.19.2026.12.15.12.06.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:06:03 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: David Ahern <dsahern@kernel.org>,
	Stephen Hemminger <stephen@networkplumber.org>,
	Jamal Hadi Salim <jhs@mojatatu.com>
Subject: [PATCH iproute2 5/9] tc: police: say why rate with avrate is refused
Date: Tue, 15 Dec 2026 12:05:54 -0800
Message-ID: <20261215200559.1930298-6-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261215200559.1930298-1-dave.seddon.ca@gmail.com>
References: <20261215200559.1930298-1-dave.seddon.ca@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

A police action with both rate and avrate is refused, but nothing says
why:

  # tc actions add action police rate 1mbit burst 10k avrate 1mbit
  bad action parsing
  parse_action: bad value (7:police)!
  Illegal "action"

act_parse_police() returns -1 for this pair with no message, unlike
the checks next to it. Print one, in the words of the pkts_rate check
below it:

  'rate' and 'avrate' are not allowed in same action.

Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
With action_errors.t, to follow in a testsuite series, the 4 rows for
this fail before and pass after. The other three lines and the exit
status are unchanged.

 tc/m_police.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/tc/m_police.c b/tc/m_police.c
index f5c538c9..cd62c4cf 100644
--- a/tc/m_police.c
+++ b/tc/m_police.c
@@ -164,8 +164,10 @@ action_ctrl_ok:
 	if (!ok)
 		return -1;
 
-	if (rate64 && avrate)
+	if (rate64 && avrate) {
+		fprintf(stderr, "'rate' and 'avrate' are not allowed in same action.\n");
 		return -1;
+	}
 
 	/* Must at least do late binding, use TB or ewma policing */
 	if (!rate64 && !avrate && !p.index && !mtu && !pps64) {
-- 
2.56.0

