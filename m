Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796422652;
	b=aOi5yotmV8Lr1zmf0lS1YqrC77suXK0wJj4Wc3kT48fXCmH46NrstE6h8GD3qCNFNVIk
	 aPokyeEOVdZSs+Jo10fjzjRgtqQ/DPTKohwb8UMCs0Kiyf5pkb6cIiXdAvcsy90DNXjbn
	 v9WptpVZDJ0owoG1WBpgtMW9qTnlJoilgDfAUIKDazDuQjoWqBtN/3ktj8SGEUwGcGm9G
	 4omMO2T6IMnhLmYQAf0qmCIyhv7hj6DsUxxnHGW5Mt5ZibcpfKeQHVQPaNi1ufGiy0nzB
	 ZpWhAzproiRD8ktKy233TB4LdEGGC29PWSIgzK3NXhIEjb/CryBSnviBC+r2QoJ8vjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796422652;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=cZ5Kl8OEhpL8jVxTG4GPfuZhI5zoOpOIZvg/zGwkCqw=;
	b=jIEXI6+T1OIDqeToPxi4jQhXGQMmhUUH2vNFv5TWWgeUeIdtM2q/+VjgDBq3WTWKjgpR
	 H5x8N4z96aB8lLenKmiyEMs7oXs4bSeJUEsoSNQaKJ4t3v6oF/BficZQNQdFT1vK3uLGg
	 SAGATqNNCHUfkVEbDEy1HbpbRxBpZ8hBNZyW26O4FafmN4BaKGPDtbQUBdMWV16+ZoqNZ
	 BwNVcTUi05C3R93uZOfVPEC/NfPiDzN81nFVOWHx+mdxFCuTLYJ7qWW66PcqRpeucMd0A
	 7B4OQwor+KtNZTpG1SR7WizeIW5V1SFGKNJpq6Rusc7J8MMsqbElxkitiw/WwxpUNWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=HmJGfbNe;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28074606A32D
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 22:17:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28074606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=HmJGfbNe
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3866a784546so2030438eec.0
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 14:17:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796422651; x=1797027451; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cZ5Kl8OEhpL8jVxTG4GPfuZhI5zoOpOIZvg/zGwkCqw=;
        b=HmJGfbNeboSRWbhM/S/9kVKysr/ChNOhdOKjIhNFdeYJXh0i6L+H3gwmdkol6qG1bj
         VSFzPZ6Dq0nGiclHiDoGnqWudJUDmuwyPBw2/3wQA9UuUgZl1wjU4PDSE+CacrK30JQE
         7ThIK8PeaQF4/56NeGcvh60JxV6cEXapapUbksO8+P4wEPYQMmB27ktD4oENPkzF8iNa
         GEndG++QaRfkJdDkhIVc4CZf+OKEWxqctbiUlOxcYdLP8MpTzWYCTjlkmHmx+gDFEI1g
         u1PIo2jjyyL7OWYEmxwV8820jpMUoyaF76dOcky85rSZki0iBo5b2EEmRWo0NRkjgGDY
         cosg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796422651; x=1797027451;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cZ5Kl8OEhpL8jVxTG4GPfuZhI5zoOpOIZvg/zGwkCqw=;
        b=fokno3AIN4cCYv+TyYhGjsUbYwmtW1TNa/G3pRYwQzsZpy3Qs/UOW5rgm4MuaFXE/W
         f/K82AyIc4bke6SI+Uy3Smcdy7NS6WJPouCAo4rHB7gHU1lIFpiW2EsXAYRc0YgFUrOc
         kzPlrAaIhSDbhrzMgRS7CJv8xK2IUOqoyVdY100AkHczjuz9GAaTzCBUkaiE3V89Umbk
         LXK0uPWPaI4dIHkBPJ4mSkUHGHWU9rLKd5e746vbU1kuv8lHtOvezwyABuJfdCdjlbJj
         Go89Zl23v6u4XSkXejq6g/xq85/BRLq0V/jHVGEzobpzQNDFYWLWJ0e4T9cwFh79jvh/
         sJ1g==
X-Gm-Message-State: AB4q+uEpBvqV8yn+zu9K/YVM4RyHShnA8w6ICEwITTRS0gCWcAuVy+tq
	RO6I0Hf+2/HUWOps3t/xCJxXx9m9/ZI0V9L9OsxptUlsJbuvUdh4GKIVXdKddbVtImp5FKSRe3u
	ssTgM+lY=
X-Gm-Gg: AZFdTZcmbybtzOYNfPMrgq7LNmh5EgaBLqb9gYJu9L9UqTfTHz6N7rhU02CAst2VT7w
	+RwXKId0X/a5I6yo65ZZ6de8k+vzFx/0EwfXiDtOAMYjWwQb8nPCDmfZx0wXMJAdjujFfsTUAPO
	t2YKAmffnnnaihLrCZQ7rRSdyU2qYa/17vleywFY5YE1iZvH6sGgbPPzYrxH9pf8hy/FUI6LvRo
	GEZnORYUu2Tvh05ZsQXuB4sJitCX2IY7DihUcxjm3aO7LYUTUsZYxr5VQVqFVfYu/s9gLwedxxz
	uUHewZeTlFSuqo2Lu6aLAuzQUqFs67a8AgBqlryBK0Z0dgqa04m1gA5Bt+lWK4/xV8Sd20s3dak
	WCAGC6FmEolgg4S+nFmoxbkHQiH2nbxeBmv5N0QPv1WygXTg4JPVhrZM2RPCBmWKcQhpz2Yidaf
	fkL9m1ydB9IlUQcT9ONG3bnobDB6F94tfGLWgMS7m0V8cnqOyDc9FO2z37rjlpPm0+K6q4SJR/I
	jJcwlnrc7C99vCtNDGzzc5a0hZdIGHDfyqjSsLi27i6Gxxx4xs1hJiuhZjXgy6hG9I++J9Uoqrn
	vd1aPRXMNAQ7RwfmIRFRewdwb2qApnNSXCm8He1m2bNX9PPSf+VXtHW4QjfQm/5JOEZ91hNP+v+
	snRGfINkuhYtGCqXgNWS3JACnw/lH+X4QPetfwcYhz15xBxc5
X-Received: by 2002:a05:7300:df04:b0:386:b070:6f1c with SMTP id 5a478bee46e88-387521080eemr4606263eec.21.1796422651044;
        Fri, 04 Dec 2026 14:17:31 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c102esm10933749eec.13.2026.12.04.14.17.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 14:17:30 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: io-uring@vger.kernel.org, Pavel Begunkov <asml.silence@gmail.com>
Cc: netdev@vger.kernel.org
In-Reply-To: <8e93a756a3b8fea2be7935d34e1b833fd98e40ea.1796301395.git.asml.silence@gmail.com>
References: <8e93a756a3b8fea2be7935d34e1b833fd98e40ea.1796301395.git.asml.silence@gmail.com>
Subject: Re: [PATCH io_uring v2 1/1] io_uring/zcrx: don't sync dma-bufs
Message-Id: <179642265020.177269.17391335634661435645.b4-ty@b4>
Date: Fri, 04 Dec 2026 15:17:30 -0700
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2


On Thu, 03 Dec 2026 12:38:24 +0000, Pavel Begunkov wrote:
> dma-bufs follow different synchronisation rules comparing to normal
> memory, the user accessing it must use proper API like
> DMA_BUF_IOCTL_SYNC. Don't sync dma-buf backed buffers with the
> dma_sync_*() family of helpers.

Applied, thanks!

[1/1] io_uring/zcrx: don't sync dma-bufs
      commit: 7e3dc305a86e40ce1f9cd926ecd06d339468f5cb

Best regards,
-- 
Jens Axboe



