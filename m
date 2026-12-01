Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131996;
	b=W3QGPe5vtqSrPJrAZvKH+iuBgX8MxatPv4td5pkpsX7PXmzDS7/9KSin92YFXdW37PQH
	 cwrnQwfJlq7do+Fc5RP+x/myAID1nwTDHZEus4DL2Yul0GCJdzWhsQw23B2ZqWPAtibGo
	 DWl4Ax0vMpKAbAbPKYl6xdRbvKcsdM8tpF6htZ+mGy3mkB7fNW8/wn3notx1l7k3lkybt
	 KhWtAe0ZFrjwZs3JCfzoDQPJewi9QdeCQYBi86gwxQCs/6W6y8jgjRaf0ZPEvOhYZeXmf
	 QV77oPqEc5pXif7WHGiWolJfszezgRLcLBx8XTiJMy7TmePz0Kc/UOI9U77juKp+fJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131996;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ikN0upR5tnFQFRdpe+5QUov3FIJ73+SRb6KXQnjiMic=;
	b=GD+73zU1u2us4eoT9UjYL3c/Cz1OcQHVG1EAWPRyJ4m6L6wDqQWHb3/YQ4xlg5gdCXak
	 MNMSAy4GgEDKfcu286Dzw2qtmUPTg4mpw3Lymlcs2yMZBQ8lqsP/ax/cJkeDoxCyL4zSi
	 rekoxHk9bLup90PogGCjIhnF7Svkf/oU+H569DZWL7vwNI37R1Z/kNV/1Y2MdyYMh+L5u
	 p27jCZV5LkrVc7VwSHQKF5r6UiitzJSU3S5EmiCBQnxZ0NorbMBw8znRGYYvFBmy1aEux
	 kD0/iLRgYQ9nDwy4gBB5ZsWDaJl9BoaOcOP2AtR9DNTcPQFmFoOGIp3qEAfZjgLVbrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=DSUvV7+V;
	arc=none smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67DB9606A320
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 13:33:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67DB9606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=DSUvV7+V
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-91e7af9a67fso72109846d6.2
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 05:33:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796131995; x=1796736795; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ikN0upR5tnFQFRdpe+5QUov3FIJ73+SRb6KXQnjiMic=;
        b=DSUvV7+VuyuT45QOwhZPTmKN7YMqYzMsqq0aD/RID4AnYNJWgbXOxsXI2FKRP3RAnD
         wWpFtrdxZdSQmBEZIvR+wwYcYpuiezetCXikj/zcU1kCT1tqlGfIfFryVgZrEGHFDfBU
         HzstpzGcqEYNUoXr8V5HELv9C60iA2ZBkLExBOtiPmEQubQzLF9+5LXNe0GwBbjB5bJ0
         U1bIbx6zba18gLYDwSdrd6oJszObfz8LlkpbYJWZFSrMMZQppipvnxHjgYagGUhv9du9
         bwUxAXle2OphlGKlwDWRpE+99WudWyPWwHqbuXrBKmnMCr9lTofU9KcX9WrRN0ssh9zQ
         M6tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796131995; x=1796736795;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ikN0upR5tnFQFRdpe+5QUov3FIJ73+SRb6KXQnjiMic=;
        b=CSffoH1k3HaZV8Oj8a1YKWaPHVCYPUDwSfHG4id6k6Ksy3x3vyioWAUNGl425/RRPb
         lBsxX16lJ95gMkTyv+fTtWoSkq1XRquoIn2nFg6cXOiJ/xLNphx4FvKSMm0N54CeJM+v
         /4NWkfQMkOO76r5tAr9X/p5wkZ8zdjwkydNUnGij0vbJswBu7vjtrk45S8cGxmiJkYnT
         tRddSavXiEtmCMTmxdDFFAuLbuNjcgUxN/sCvht5RpvY1WCBaf3vQTKH1rlSOZYqCDJc
         HVZOh1y1LLXcUIVBiMjLOk+gcgmze7xXG032SIqBBPzIsrTmEip7pLd4rveeSkMW7UD8
         fIUA==
X-Forwarded-Encrypted: i=1; AL+hErGiQBgQMlvc6ZUtCzRxvWf6EMKwpKDeeF5JnKjEBQqZMqGZZyunGPm7cpnD1qp4WNsdj7ee3TE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Z/lbcO2DqjomK3eecXhSMoYnOAApxYlgRj2AwYmnfYwOX3PuG
	8TxQvhR0rOMRNzQdVxQnaN5I7tL8FMLC8ey6kjQDQZi+uzPcfJgljrMp+8MjePorkpk=
X-Gm-Gg: AZFdTZdRZV+1nvVgZXq5VqYHoYJtPEMepox8IXs8szTWcydurXqg6gHZa34fh2fABP5
	iziLNPEHk7o7MuVtRL6BoIGuUtnYtEzt9Mq0rha//y8hb23wTzXRMx0srPXDCb1oB5C9SN0zgH7
	nS7cK+rU+zQfk/wx8ULvV0AWyiXEXMre2FkhNnJfPM0dbqS51NjDkaYT5rgIwL6JDBLd485Drww
	YKwC+JZyuPLKgWrU6EQ4nSkT4aLzWm478Da1n2li0YFD6jSNgsTZpRVVSIyDWJPUvj1bydljkUU
	1IqlQjvhRIfSuu12q+sjV800rTrCM8dySdHkhOcyHPiNApu/EYW+4vJOJjxCCXvXJgGZUzHkkva
	sSMewGxvpKo4D0pc+832o49sWTJpUEVFSYepyge35KssI581d/RHKhHHo/ApskXa+U98iQAZGNs
	elQf2mNyiruTgMdAWrt1dSC5t7pEtEly/UQ8n9qAUFIF3xfK4hoc2gUe8n8KEK5qSto97vuO2l2
	ak3Gg2kFyFjAVXKUXdsHRtF7jaFJ5OsYocood2tzx2WPu6rQKOWoXOyG3DWNJh0M9QFEdjMM2DW
	RnwBOrMk8dwI3ReljxsRYdXMezlirpZSPCAFTkUH+UbaLpoG1HhSOHmS6fj4J2aTUlSKywNBSrY
	WQg==
X-Received: by 2002:a05:6214:1d06:b0:920:faca:a7f with SMTP id 6a1803df08f44-92134b393a1mr711905506d6.48.1796131995409;
        Tue, 01 Dec 2026 05:33:15 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:f93e:7018:6806:9e16])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a15b99sm323278196d6.38.2026.12.01.05.33.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 05:33:15 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Mahanta Jambigi <mjambigi@linux.ibm.com>,
	"D. Wythe" <alibuda@linux.alibaba.com>,
	Dust Li <dust.li@linux.alibaba.com>,
	Sidraya Jayagond <sidraya@linux.ibm.com>
Cc: Tony Lu <tonylu@linux.alibaba.com>,
	Wen Gu <guwen@linux.alibaba.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	linux-rdma@vger.kernel.org,
	linux-s390@vger.kernel.org,
	netdev@vger.kernel.org
Subject: Re: [PATCH net] net/smc: abort old connection when peer reuses RMB element
Date: Tue,  1 Dec 2026 08:33:14 -0500
Message-ID: <20261201133314.21489-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <de75d515-59fb-4be4-b523-3ac3d44ce62c@linux.ibm.com>
References: <20261129001734.78551-1-bugs@stellman-greene.com> <de75d515-59fb-4be4-b523-3ac3d44ce62c@linux.ibm.com>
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

On Tue, Dec 01, 2026 at 02:09:51PM +0530, Mahanta Jambigi wrote:
> Can two handshakes deadlock here?

Thanks for the careful review. I agree with all of it, and I'd like to
withdraw this version.

A follow-up test on my side also found that a connection killed this
way keeps its send buffer and RMB marked as in use on the link group,
the leak Sashiko flagged. Together with the deadlock you describe and
the stall behind smc_client_lgr_pending, I don't have a safe small fix
for this version.

I'll wait for "net/smc: fix sock reference leak on abort_work cancel"
to land and then look at the asynchronous approach. When I send that,
I'll word the changelog around the duplicated element index rather
than the shared rtoken.

Andrew
