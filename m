Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751659;
	b=vO6hrcxOe7tLCRMZOMa52LoCJGOm+/2ehDNEf7t/L/QATesTwwLLcP72g+2ZqRq0q+Af
	 3ODWmL70mRDnjEj1X04BiL4gtn1xgGtC8682+7Veyf1o7DW4HpaxbULmuDyoX+bH4gz7q
	 bY6EAvCIA18v4rhHfqbcK7sW8YdAIjnTVSH2um4Vsx5YTnXidaMvDQeNJguHnes03iw6u
	 H/krrFyDhnkkKDa+XWHofrSiy2QSfijU8OaANfG00C9BkaxYYMf62EaQZn1r6H9ijX2O+
	 6XF1FcCThA8R8zQ+tm/nsquf6rDpJk6XqudoIjf9Lwl1PUgZWUhc+2zNKLbegqntLEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=uaj90c2X45vuHNUgKMrLr9Wiu+ZWuHkUL/U4cYMFt4M=;
	b=XhJbKqn+hJUCbJg+dFdbghRtnSK2hni1rOCWGYid4i9elVMG98CpoxG7H4w9RRSEnbat
	 3Oc76cvJUzgOsq1DWr1hjoxKntJLD5ZGqUc/U/qJGkijTRovlotZWBrAte2QlTqqytt7i
	 BsYjJ6obAtRjAaFUG0b4hras3QrtAtaNLSKBa2qvkOG8bl3DXupstmMxGkiHfG+bHVImO
	 vwPppyCqfmjK7vELdaG1CdIpGERp+QgJAi7e+Lu23OP0Ea9Vui4OcBaE4d535FziYBE1d
	 7AzinT33Qp5BZ8TivUX5cSOCzfD11GJwrboPiOU1efkVYZdz/F4qiu4hPjzNxld7YDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=mt0BPeHZ;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DA60606A695
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 17:40:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DA60606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=mt0BPeHZ
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8e060f22dc2so53908b3a.0
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 09:40:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796751658; x=1797356458; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uaj90c2X45vuHNUgKMrLr9Wiu+ZWuHkUL/U4cYMFt4M=;
        b=mt0BPeHZWFfdvEUh3MNeDPIxy6iJav+tdBRZ6HOlWReB+BQojqblzul3wW8r4IEEoU
         rlVGjuqIVRWbQcZFoKsAsEcXPXPCCpni7Z/NYJvgrm+3Aj4di96cJ69pMWL0D62NEJeT
         HnUM7EjBkkTAn3bYIiQi5l2heKcwp8ZOq5GkqogsOaMLW6UTXhvhK1OUhrncuFpKPUoy
         CXwg/6z80AR//a1YRYjnDRE58kIpp17/BPQIERCK0LDYi/ES0/zZr0Lb2OGlpXVNBBB4
         FdGYhf4Nv98zWct2fmAQfmO6hWVNo7HBm62ZJjbd+U41fBFs/BJaczxoRToJoslPtQUC
         fOAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751658; x=1797356458;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uaj90c2X45vuHNUgKMrLr9Wiu+ZWuHkUL/U4cYMFt4M=;
        b=Zcw8lVwxC/C4c4bk3yDn+bqvOrv47uZBpK3Ix3pfMcdXqUIXysfIEp80Q/FHuxOvmW
         WwP5Aw/6sI46NqJSiurHybiU2JpeV45gAUaCuZW/Zn5pSrRyA9Iox4OHaKigM9Q/0ltJ
         zoEMaghTM9SFZmtENiuHuNIC7FES6Zt3P6XwWLx1XJApQ//8rdmzpk7dDfJ2qU51aDSZ
         MliruiewsdxOB9opRsjYZxV4e/5v3mrFK8s/SoZjsYGDeEFkJ7KFPy/mJ3xaS8wL4IKI
         mtPDJgjQbVQEAFixqz6dT93uFrlEG9GaCltXcAQuXvbDdDSGVWFMzet+MgGRpL7jiWHB
         AsIA==
X-Gm-Message-State: APuU4Z9lNAD1Ytw2ItF25MBUqmWmncO9XIicmQgff7E7DVd7m0ZLOb7e
	0P6sOqbz+QqzkfW0zPCEIZOyRiYO2Z5XRRirKQeEdbE0yOPg4YvFcBLXtb69IZNFl8c=
X-Gm-Gg: AZFdTZcT6wuBq42wIhGONz77TU2aBEg2MD0AYhJbUydN0X4CX7P7u174KA6kkZbHUiL
	6bJbnJdTq0qDSEWg/YJ2De6vau97/b5vwx0M1XnYrW4pEbGHsc31sOg+2hF9T6eA7onx3SxpU+1
	qBkl8JohBTbGRooJlTbvnUewO9v2sdj2fRtgN1jwKBWAJ4dVXXdZu6D5vIvRkAE/Mqd7GQZ68PR
	M9mSMZTHRN50uwsCm2ALtKwmPSvqiVT2q8Sa9JmWp6Cri52s4oM0sOA4TXzQ5NX9OMO8clP70O4
	XX+KDHZrgUh9bl8PLjcb7Jc5N6LAxl4oAaxnYTj528DGPHAhsvv32laV0jpzi8xWmWJAEBQrtWV
	4s9GPb4wHmKpqxeuE6pvhmp7tUE2DhEomlAolkmTUrWFodQxINdS0PFDqBOUKRq46wt3WHCOqR0
	EhOmv/0FlZ0ZTm4FF7X/uPHoAzNraG5I8fvREfB5Kxt2D+34z9BSw42V3llJPfcvNeZGHvnV+eC
	r5tIOdqQZKS7Fm/qUH10eQRS7QIRbHbxkGemuNdZs2D5bJznRF/TvKmT4V8oL708put3VnLhEbU
	WN+37eNiAItQCi71M95A6LloeD6mTqMwZ9ucw62scxsHnWsWJu3wkZ2c4buzGkNwJV7tQg==
X-Received: by 2002:a05:6a00:2e9b:b0:874:705d:f63d with SMTP id d2e1a72fcca58-8e4f9a7fba9mr325497b3a.31.1796751657789;
        Tue, 08 Dec 2026 09:40:57 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fb1d038bsm141231b3a.14.2026.12.08.09.40.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:40:57 -0800 (PST)
Date: Tue, 8 Dec 2026 09:39:57 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Dave Seddon <dave.seddon.ca@gmail.com>
Cc: netdev@vger.kernel.org, David Ahern <dsahern@kernel.org>, Jamal Hadi
 Salim <jhs@mojatatu.com>, Jay Vosburgh <jay.vosburgh@canonical.com>
Subject: Re: [PATCH iproute2 2/5] lib: get_size: do not copy the size out
 when get_size64() fails
Message-ID: <20261208093957.0b8585ae@phoenix.local>
In-Reply-To: <20261203064014.2272012-3-dave.seddon.ca@gmail.com>
References: <20261203064014.2272012-1-dave.seddon.ca@gmail.com>
	<20261203064014.2272012-3-dave.seddon.ca@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed,  2 Dec 2026 22:40:11 -0800
Dave Seddon <dave.seddon.ca@gmail.com> wrote:

> get_size() stores the size returned by get_size64() before testing its
> return value. When get_size64() fails without writing the size (empty
> string, negative, out of range, unknown suffix), an uninitialized value
> is read. Store the size only on success, as get_size_and_cell() does;
> every caller tests the return value, so none can see the change.
> 
> Clang's static analyzer reports the read ("Assigned value is
> uninitialized").
> 
> Fixes: 8798ab4c4c02 ("tc: Add get_size64 and get_size64_and_cell")
> Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
> ---

All callers check the return value, so no behaviour change. Fixes: tag is not warranted.
It is only a clang analyzer warning.
