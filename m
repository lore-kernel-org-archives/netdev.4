Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798708592;
	b=1mnbelD01xAHRYmwn0g4eJyshOQj0tyTAVgBLwPt8tcBz4BCdYOS/G7i9HnM2L1TO5RU
	 rDqONjAGTl+X9UuKdNC5Todmk1cxF6oMvtM4Ulo2CunvOmNMhVXeG482PsGKBU8JiOpom
	 HM5JE5ClbLUuA7NWk2EmWSYm4NcOPqWNurUgVrjNUDfVlkn0bvkW0UWdpk4J1d2QGmDfG
	 CHWe4ryVEQp8HQPKP35Gm/Asll3HOhDKndQtNRHJfXMvnbZyODBDKKVatD5RR+GJBMKEV
	 fhDu4EZPuE/mpRKGlEJu+0Py07r6LKHcbwPxmLZCD7xYktdkVZqWxOSnNDQeQmK+Gaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798708592;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=uBPg+pMtTbnAsop7uiZd9I7DDyhC7PPJPziRqiht5C3KEyZUP4Rug4IYyOdNIXJV3qEf
	 1hUrGSeKN7XdVKY4MFexsnl4F+tTjjfPI7wMApoZFqE9j+ALlILUNBe4GEGVzLZ6yLeob
	 Gl5EKxJReaOkhMl9tpG8Zatqj39S618PWYjp9Nveh2ZjWLrSLitvRckWPZJ3US5TdDMfE
	 m0hvJOgmyOb5e31RgUtcdpwFhH4B6gh1IqgdH9CH3C0vUfYXKZldl7gngW8kKcyl77WKW
	 DgcEbgxeYQ1bqfl33i0xYO8ju+g77hN8pw1y971PQiyms2fGt4OW6pL3MpJPgTSjaSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="K4piW/OJ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78D75606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 09:16:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K4piW/OJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08F381F000DB;
	Thu, 31 Dec 2026 09:16:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798708592;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=K4piW/OJbLzOkuvQPqUGas0K12J2G9oV6fF2r0tGBtnXjX6HVaaGkYnI/bgM+Jv9w
	 AMVI+Wt+KlfbRJlJBDCEJYAWI21GCgepJXvvgi9mIMJPRhMJEphUj9AX0DRoIMKfFf
	 qaQVAybGBq7p80FO9AY/kbnqLxhvKMR/C8t3zlvogB2ubEbMoWakgP1dzkmlbABPYZ
	 rsj5KD92fj4DWjKkrw6VfWEy0ytOIwSnBLBEaLB/A6e53PihC/C/XbjZHRFZuo6sh2
	 HL+2Yti1h/WG37pOJDbiMGpLjL0j8+RmGAI0ipYY6wVIV+hwsH5gLtTHGyyBcqPYkT
	 lNi1ORpX4svXA==
From: netdev-bot+sinfo@kernel.org
To: Gilad Ben Yakov <giladben@amazon.com>
Cc: Jakub Kicinski <kuba@kernel.org>, netdev@vger.kernel.org,
 Eric Dumazet <edumazet@google.com>, Paolo Abeni <pabeni@redhat.com>,
 David Woodhouse <dwmw@amazon.com>, Zorik Machulsky <zorik@amazon.com>,
 Alexander Matushevsky <matua@amazon.com>, Saeed Bshara <saeedb@amazon.com>,
 Matt Wilson <msw@amazon.com>, Anthony Liguori <aliguori@amazon.com>,
 Nafea Bshara <nafea@amazon.com>, Evgeny Schmeilin <evgenys@amazon.com>,
 Netanel Belgazal <netanel@amazon.com>, Ali Saidi <alisaidi@amazon.com>,
 Benjamin Herrenschmidt <benh@amazon.com>,
 Arthur Kiyanovski <akiyano@amazon.com>, David Arinzon <darinzon@amazon.com>,
 Evgeny Ostrovsky <evostrov@amazon.com>, Ofir Tabachnik <ofirt@amazon.com>,
 Yuval Sarna <ysarna@amazon.com>, Shai Brandes <shaibran@amazon.com>,
 ena-linux-upstream-maintainers@amazon.com, Osama Abboud <osamaabb@amazon.com>
Subject: Re: [PATCH v1 net] net: ena: extend support to 256 reset reasons
Date: Thu, 31 Dec 2026 09:16:30 +0000
Message-ID: <179870859054.3287.8684365588948964101@kernel.org>
In-Reply-To: <20261231091402.3128-1-giladben@amazon.com>
References: <20261231091402.3128-1-giladben@amazon.com>
Auto-Submitted: auto-generated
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

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
