Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795940946;
	b=JM28mjMBscJjfgJCxRepdOF+C3OtM1Xvxo2lsOYSiesuIOxIQsuYvvj+RDb6gKUjXTk/
	 Tcjub3ZwaW6Ff4pE5TsJ/vCeTdozu/zjOgFW7DYI2WJMIk1WZup8VhCh+UBqLqRoSeinU
	 JVniPe56Lb81riGNM/GAwUiH9qnF9F4IBTdAfTLWXxP9g4QSWZA6fW7Y/YJpz5f26Zm4s
	 IeaxA/fNw0d6QqCBe0ObGkOCLv5N/b3nTkIysGWUCbZoJ5zCNnRWSVnPG9FNcGNIHBxz0
	 y8Ax6XgB0GMtCYnVcpuesVf7YJpUmkzpkxnkNgv+Wuw62cLMeOFHVSI+T94LidK0RKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795940946;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=n8oiI9xwxtforzqYm0zJR6gZ3SWrbZC9/qIImGX482w=;
	b=NE+fGBNvyWZ9tTchWT6ZbCgU5phJDvo8R1tk2BUHRzEE1tpUDiGdg76Z8xewsxfaRTL7
	 MMuZKpE41ms6Xr7AYULQedKJNOgbxVb7Z3ifSiO3Lg1l0ZVTCqgCmgTr0wCByOd9kl+pa
	 XLGa21f8dQ/kNuByScqN7bG+gb4GLWu7aS89WlP7M17yYQ35IabExSni3nNOodbiI9M4h
	 dnEbpmlECekG1yzxJ1jrWzoU0Yw/CknnA+0SFIGu39orQtS2TllpLHczwHVbvzR3mZDLn
	 fr/bA0Z/Pvom52v1Iwh6Wj6NhgByA+Boc0f5tGv42VGUBmoOVO2kIBFQ21CwzsaJVZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TKx338m+;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CED66606A323
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 08:29:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CED66606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TKx338m+
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-386d1859e1cso3665651eec.0
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 00:29:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795940945; x=1796545745; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n8oiI9xwxtforzqYm0zJR6gZ3SWrbZC9/qIImGX482w=;
        b=TKx338m+Zk2g2lh/5s2wsP9M7JvnQfv8c2h+j4LyBhjZ8CHn2ipFCWc3V01bR3vm31
         ToXFR3uMCzL1KTAuh6ZzLus/ojYFfKMujt+ERRapr4p0Z9pLfI6YU0swRHfsJ8MS3Qr9
         F2UQwwgGrDEbhbKb1R4hipWRggpOhyQPeYQLf5/YCdZfDUri642ll+LYgcS9t/fdHBRN
         OzF4miPIRfOsxJyqQSZAI8+9GaDKUJn9JoWicDsWWd+oh0My06I1B1yNWecupF9vfBdo
         Ifau+DALUXGgw+iEIfzO+Fd8zmd/ZF3NQhkjN5Cr4enfkAaeZHNSQZcQ+hsYQeWjPmjo
         hwDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795940945; x=1796545745;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n8oiI9xwxtforzqYm0zJR6gZ3SWrbZC9/qIImGX482w=;
        b=tcrl/JxkcNU5iRiPPSEU9TG3oPo+XxE7st/DHsmqYu5UJN2J9KD4w7ZK7T54Cnn4EF
         UErGiAGOCU35A12rxdTtmbSgEZHSVEzVl7IqY0nyU/wmNxJg8lbeqRaEC+4DM2w2qruy
         sentV/7FBJ6gpHDYzuIlaZ+6pPEJPD+nBpvUuFxIOCWbgVRglKJhHx+1edA6jQQOSzW8
         E1S0Ysf2RchUB3zI8owQ/pbr4Bgsws/JG+Q7PFZyc+UcgODzBKeaTq77ElwyibEaHBg2
         eWxecmycuz4T6aZcNN/gInhTttCCK4VNjQIO8UviGuIcsjbKSrKWa5g7qGinxJ+AjK4O
         n96w==
X-Forwarded-Encrypted: i=1; AL+hErHtSFDuL0mqK1/cdzCNMtHyipNwtmenJly+7NdiPfN7JmNBMNDPfpQUuGSju+i+LSvRmrra1YU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/STPF3JOQfdNRrCezS62var7MekZ/YrlTQKqyusEvZU9e1zoi4
	hDz6eUOqdiU+Q12fs+pjSrphEGahliIlMtlnF6b7suKJOQwVlOHGrRt1
X-Gm-Gg: AZFdTZcOaDN8VprDj/bgPrvBKd20+rfw8LOMshA4HNgDfJhfF+8PhHPPDdKLCe5rPUe
	GDv5cJB4veTNX1mTJ4e0QPvU5nFmm8nkWMXbgsz4PRcbKHPSruYBT+UptU9ILvVDSHdSSDZQ+ud
	YMX4vFXxKQNQJq5ZH+K8TQpJy8yFC6CGX6qEcWXh05cWp4vmuVeV7hWI6MtcaSMCFuUVT7y9/f2
	JRjUlT/FRHpT/qoSa303BT9vCCJTqc98PZvEuJZpAhtGmCCcyFbJbcsTCnlBk+bezzedqwP6zoI
	CUBejJMpx5cBGNaTV+5y+1doy0ckTN9jpQC6D4DmioWiMvagM4RHGHOovH5NXYPNUqReCKyN2s+
	n3jtD+ogrbER00cXOx9bIBOXgD4BhRzchHtk2LahOWCj9ki83Lp0Hr1gUH3yjP2D/Ec2xvSXxL9
	C/VA2BloIhSAKd6q1g2tikLPUaDBRRl8qjIJbJYaxzUEObcBaiNASFRNRW9jpejSSJdKq1Fvm81
	wfrRPEPJiYsNJtHD/Xf1Ad1gag066EfGDxxnHzfazvKl/QeRZn9Ae6H4n+ivGF92hrG/6VyzIa/
	+IXJC+fMsMrXabn1Bz2uecLYdg==
X-Received: by 2002:a05:7300:51d4:b0:384:fef7:5876 with SMTP id 5a478bee46e88-384fef75c78mr33144123eec.24.1795940944761;
        Sun, 29 Nov 2026 00:29:04 -0800 (PST)
Received: from localhost ([2605:52c0:1:e99:982a:f6ff:fe2e:6e83])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386d605c894sm32417441eec.2.2026.11.29.00.29.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 00:29:04 -0800 (PST)
From: Lin Lei <llleigoing@gmail.com>
To: Matthieu Baerts <matttbe@kernel.org>
Cc: Paolo Abeni <pabeni@redhat.com>,
	Eric Dumazet <edumazet@kernel.org>,
	netdev@vger.kernel.org,
	mptcp@lists.linux.dev,
	netdev-bot+sashiko@kernel.org,
	ncardwell@google.com,
	kuniyu@google.com,
	davem@davemloft.net,
	kuba@kernel.org,
	horms@kernel.org,
	martineau@kernel.org,
	geliang@kernel.org,
	llleigoing@outlook.com
Subject: Re: [PATCH net 2/3] net: bound receive window predictions before narrowing
Date: Sun, 29 Nov 2026 08:29:00 +0000
Message-ID: <20261129082900.2001560-1-llleigoing@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <a64fbd90-4cba-42b8-977c-ac98171c39e6@kernel.org>
References: <20261117052200.1507847-1-llleigoing@outlook.com> <20261117052200.1507847-3-llleigoing@outlook.com> <179516297347.3136.13553293180683672285@kernel.org> <20261129063755.1972521-1-llleigoing@gmail.com> <a64fbd90-4cba-42b8-977c-ac98171c39e6@kernel.org>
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

Hi Matt,

On Sun, 29 Nov 2026 08:50:46 +0100, Matthieu Baerts wrote:
> I didn't check in details, but if this behaviour is specific to MPTCP, and
> if it can be easily fixed on MPTCP side, then better to do so. So option
> 2.
>
> (Note about your previous email: maintainers and reviewers are
> currently overloaded, and I don't think they will be able to go through
> long emails replies. It might be easier for them if you send patches or
> new versions containing short and specific questions around them.)

Thanks a lot for the feedback and the helpful advice! I will follow up
with concise patches and see what the maintainers think.

Thanks,
Lin
