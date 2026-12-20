Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797762986;
	b=ZnZbmrHs4DMLHHp8vu/SLnq1j28k9/Ql6Mhib1FMvNz0QYo0RPFPb9WpoB8X5YtgtXs/
	 s70dA+XJnmqc81vLnJ5ejRm6+8bB182MgIYv23wGX33w8KX4i39jatGvUn8gWiXreqJFe
	 jPx7VL6Gyy9AZiFAJpP3uUiHk770QxHgT6VOj7f48aPi1iEqIgAul79nowbVCvUh5RZ+o
	 zw7BI9w2Mi2ch1AQbZxFAJOygievv98YqpuxcVGL25ChasTmqa+l+j8lyHNH6liaECRYg
	 /Qf7g8x9wCAfpJPc7GoL26Owz9e7qZIidHsFG13RgikpnqNIBr8Su5glA5bN9hWdZjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797762986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dnqeC9432LhLaVBRiaHMXDA6FNvWBpxu0c4zLi1xI3Y=;
	b=zOSMVs/oTOPBlzgo1vSUshAD0kkxmeUPpmva89nAiyJP8Si0tYW3kirb3etoa5MlaOwZ
	 i1fKWcDurCHQOqUH6Oxt9D5MIXHKf48Xu7WEkBdah+rNd2PExjND0J8HW8NJ07K8LJMuy
	 NgUxFYBUdFqRS6viVr0PrNLpgSit2Hm0gyhMSGuIhC/VBjiDCVVD2b1Zwmi3Po1tV5Gi0
	 IqkYOR1jWXgA1cirfhBx6ZJueIwYTP2rOS0yHAhKOtayOrQA1mPqD3nni4OXFGv+3rlM9
	 7Mx0fKnduoHFSEXLT/RigcQjno0BRUcb2Aqz0I6iANTpWSmbj7mReqnhZOxyRRMvAUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=rNCrYRvs;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB9F6606A31A
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 10:36:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB9F6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=rNCrYRvs
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f5298ef30cso29985635ad.1
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 02:36:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1797762985; x=1798367785; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dnqeC9432LhLaVBRiaHMXDA6FNvWBpxu0c4zLi1xI3Y=;
        b=rNCrYRvstHwg9AL8CrOdgGPt7I7yB/yjQnhPCANCJjHSomqF3vlK3RHfs1xg2UDFRh
         TcL45iCOEBj2Q+b+Vz0qocLhCt2ewCIIDvkxqFBn4UYfC2sm4uJW4urEq14d2jLo8EqI
         tUpmqJ3ZmLnS/vj5hsPAOlKR6p1hafcERJtIiu8ymyhB196HfO6XNPWfdkWezlwCIOmN
         fXqMYki8Z7fnQSZp/C1ZAQAtdl38cNiMXnojqI+sUyYJl25Oqqxg6Hh7cqtVMrIKJK4L
         YI4rKkGUASCryuVT317bxZOQ0Rh7VhITs6zMFhffLSd27aLUmCKrdsJ1Ck7HxuI9X4HL
         osrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797762985; x=1798367785;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dnqeC9432LhLaVBRiaHMXDA6FNvWBpxu0c4zLi1xI3Y=;
        b=qr47k25gVFj6jomWbFZ4ASGz6Dekwr1eZghmMvW5XQLgsZ64zlQaejRqszdhWzxVqn
         d8dXXLT6imZDF4txabI8MfXEBiNXwx+qIEHkZI2p2Xrpk354ggubYTyCKsdpOvHutFSS
         Jh4OxK0H2AQEsgQ0Yoll1V5Qk0DmlbCMTcjnQPJsG1sxYi2K/DXKby7LZi79O41lQsav
         CS2VM/iKgeyqzTaQqYNoeLIchg/A+DGvP4IWUO/33YCZOvSPfjhtqdB3X+4qGy1HnmHe
         hj4mzS7lxyNMdQ5Tak/Fet94ANZWQjJVrylEcOhbpUfGyvrMTCIde2f63GGdboXX80Jn
         nhdQ==
X-Gm-Message-State: AB4q+uEPhydM3OjALCmQ+CSJbi7+6LZvPz5qXFoTJzyvpX3y0UlCfCKV
	PtJWtMnhPXoaU0hCHWNWsgQcgDG+VQR6qnOPShaj/8BeonXc3g7dv5mBakAJMltIQQ==
X-Gm-Gg: AZFdTZdJqV+LhAhGytIOfXTE+r3KYu3KMfTI15xbNFp2DVQYmhm1hJt74XsqDdHR3yQ
	kanaauIxRSF01ebAiwFH3nk0FMuHiRXamOJDgGxccPBUAhBERG3JacNCv114G0hw/Z0Upt5ceE/
	pvmD4JK+TgMu8ZXxrf+APHfUTT3sZbZ0n8QtGcnqUFmaZoHRzdXTewIDEe8DLAoOvmKavMS1LBP
	bcQKXbwgFAw9/4PBEePM0EP1D3YVJ8cSBAZtwPXDdNP7wGTliLD8PwPLT0iR5YyGkYOiKJ5ELdX
	ke2Q6ra43FbQRfHJtKXMR8/RQ4dFIvXhLfJ9Gsw0jZfBp4noC4lms4+4gXCL3Uzzp8d/UpyY3lJ
	lMXDgBuEain3PQjfdd3ObCZpFsw5xdPFFmucVLr4rjjvTANLnfW5s6ILHnKuDsEiROmKX2ha5gj
	SVf2viTuVJMvoFeNG+pmve7mGCHVxTlje+XF47E/F4YdG6vMwuVeFgbLwKQXs5MSZxeJbW06Qn7
	Ubh5KyQW0hbNdjVA+HtBZySqnF/oO3LuMQJIzOiJiQqF4Ke9wOek7mvkCHpz4YbeFcarOXP1N2H
	BiwhXNbjEdSH9A20aeie6uSla1VJQodj2xit91M1PdfbvRjZOuWlCK8xM1FilQ2wXcMfLLIvdP6
	cZ4KMC8r5qJ95W0Ow3VRJ7GCP8SkExWLvCJJKhg==
X-Received: by 2002:a17:903:1b44:b0:2e9:6333:fbb8 with SMTP id d9443c01a7336-2f58cfc84ccmr32757675ad.12.1797762985278;
        Sun, 20 Dec 2026 02:36:25 -0800 (PST)
Received: from cantal.lan ([58.136.75.69])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21245fsm23760045ad.26.2026.12.20.02.36.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 02:36:24 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Ahmad Byagowi <ahmadexp@gmail.com>
Cc: netdev@vger.kernel.org,
	willemb@google.com,
	horms@kernel.org,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	richardcochran@gmail.com,
	rmk+kernel@armlinux.org.uk,
	vadim.fedorenko@linux.dev,
	vladimir.oltean@nxp.com
Subject: Re: [PATCH net v7 RESEND 2/2] ptp: shut down enabled unassigned EXTTS channels on unregister
Date: Sun, 20 Dec 2026 17:36:19 +0700
Message-ID: <20261220103619.2151320-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <timecard-ptp-core-v7-resend-2-6bad78c9-ahmadexp@gmail.com>
References: <timecard-ptp-core-v7-resend-0-6bad78c9-ahmadexp@gmail.com> <timecard-ptp-core-v7-resend-2-6bad78c9-ahmadexp@gmail.com>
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

I tested this on a Terasic DE25-Nano (Altera Agilex 5) using stmmac with
the XGMAC core (dwmac-socfpga). stmmac's PTP clock has no pins. The
driver unregisters it on ifdown and registers a new one on ifup.
dwmac-socfpga does not support PTP_SYS_OFFSET_PRECISE and external
timestamping at the same time, so PTP_SYS_OFFSET_PRECISE returns -EBUSY
while an EXTTS channel is enabled. Without this series, after enabling
channel 1 via extts_enable and doing ifdown/ifup, every
PTP_SYS_OFFSET_PRECISE call fails with -EBUSY until an EXTTS disable
request is made. With this series, every call succeeds.

Both runs used the same base kernel, v7.4-rc7 with board support
patches, stmmac from net-next and my XGMAC external timestamp v2 series:
https://lore.kernel.org/netdev/cover.1797505982.git.jjc@jclark.com/

James

Reviewed-by: James Clark <jjc@jclark.com>
Tested-by: James Clark <jjc@jclark.com> # stmmac XGMAC, Agilex 5
