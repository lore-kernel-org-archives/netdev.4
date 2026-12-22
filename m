Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797912448;
	b=KLFI0XjtRfblkwxFXrpoGLs4qj24d8RDAcXieZPGtFa5kErC05tAGkzI9fM9fr9BFjrT
	 tWyNfdCgiu3jHzixze4k87zROJIqBMZikA9hz9aMOfgHGAtp13CL32QNxAcjL6NqeCsd+
	 6letgp2KCOY+Dsa+g1HQSy8JNvxPyqJfuDjW+JoXlY6CR2jZ8EQpfLKjypQZr8snRgJQB
	 iwaUEyHMQi6/M3intRpQPmTXvMqDScFXi1sT7OV4dRgp8gfGYQBetFGhW41bEwnl22muj
	 mljd+4GPHLed64kkheD0809m2OFyKuD2Vcs+JuDKwNgs3l03Pnq1I2Z+Dkpf866alrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797912448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=pxbg2CHxyKrYGAfwuBfemxvHoKNcTXaRcGzZWcX3HLc=;
	b=ycNhfQjG+JxGGUEOgGo4tzw3c+2Xj157Ql4dSFGkmeGeBn9Zhmv4tKRy+7p5Ty03iHjr
	 WTfTk5LxT7Ef9UelsVgpyqAjx144z+4JLVj2NT4+PKnB26lsOIVV43FNxdKBkmZl7zQqY
	 aCUf1f0i5hPYU1nf+S5+tCDrKeciZC6nnbjmiHAekMtYUnMooLMtIut5h6h24u203clzX
	 4jcZ3ztIgKxbUlnfLtJfom+eaTTvecbwDnlUYuEy8PTp/Xuecj6GqquuxZOyMx2viPKqH
	 BAOQ2ZCi06a85bCbqMwB5w2wCXXRYeAdaxTeTUfEOBh5G3qW3qfNjZzSDU5fiKjAtIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GM6OObk+;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97EB1606A6AB
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 04:07:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97EB1606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GM6OObk+
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-3678f64d078so432915eec.1
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 20:07:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797912447; x=1798517247; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pxbg2CHxyKrYGAfwuBfemxvHoKNcTXaRcGzZWcX3HLc=;
        b=GM6OObk+PhTCYRD7T/LUEQ+cvYqkLi/coiNTl9MzKcIiTlaYdrxQgrHQmtW8o4Eab7
         j0uvwloM9P5uUvY0FcYY9EUXtVhabsm3jcbGKeP8HCVPMKFVXDwZ4zT8EuHQuGqdEPtf
         qefaDlIw96oWY1+gUkaD4LrI3VpvfuBTB3gQsYSRaxrHGsZkvXTR9WmDedlIlOZI45J0
         D4UFgxg+11BLlX8mM3fNcj02n865uNAQ/12t0JMyigrYGZTAmDQv/1HAmZJfOe6wUZYQ
         EQnCv6pXKsrnWluNs08dDXTN5ehuf2eDDVyO3x1zKBeQ70GQ8kVHldWxeDGXiMWiFopx
         jdig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797912447; x=1798517247;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pxbg2CHxyKrYGAfwuBfemxvHoKNcTXaRcGzZWcX3HLc=;
        b=X5ZvXIrJTYsD/cyvfp43wyfVvKtZEYjsm95z6Ut+AA9xQ7NuQxh/HF24yYnB9eccxT
         SssokGhGZpjpQQWD+A4IWFLd0qlNNadDn5Yb7QWJvu+WvqZKPUiiAqdlFDOUttQ9SeSy
         RiDwWLtWbL34ua3yyJuI8w4KdyTA35i5ZokQIpnGvIcS2Ff5vNZrKRhfQtVtItlt9QE4
         XcuPxv/jLfXjtSBORD0S1okEZ3xdPZMenmHL0I8tWvyp2Q+mXiW5SY7Xv8YEIeKeTuTZ
         +Lp5LXv+jovG90EqJPnAxAJVY4vnrHdZS4WWNY1E2VqBnG/zhD+EOxLEhGE5CGLB6tIj
         uh5A==
X-Forwarded-Encrypted: i=1; AL+hErFG3bi2QAmfOU8MBFAD6oTvo1cR3ow7DbqdKA+2CUtN3iGUkC7o0cPNyDKGw/fnuXhmJaSCgwk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGfhNnqanVJblERneryYISuLQWzdqRj9IcVxtPKEXj7kzpGSGz+
	M2VLxhHgddAy9c71GmmQxo1Fty+dOZvtznKAv3+UXMLHhHQ1osWXDn2g
X-Gm-Gg: AZFdTZfp7ZYjCCIEX4GEu4uHwTQ5dkhZX8CxRaJQ1IgkDRQqEN9L9mkIDEoaoadnuDQ
	27TxBo2BbzF+MDWNp/YseIl6JUMfp0yn5NrZP15Cv09FgqPhG2A+XaWax+m/abJbw2y92yHk1Cq
	5J4a3/c3ioGJ+6shsutfhGw3LpE5YGqFoSGHDKq9smCImc+9TRsHiEqPsyphGprmzjehgbimfwV
	ESsXmG8oUUwVYn2ymAznQoQbZ8NEgrAEwk+OHkyQ4qS6nahRsMUBoByLgDKz1eSfjBB5QL48nCN
	h3mHKSdM98l8nYyIYq5UlsSI5b29jPPJoRDOu1wdqil7LOi1lLAUepy+qK6KBRhJvbN/WC8fT86
	vaf22JM792I5eo6ywF3p/wU3tuZjaQhhRKHR9J69vOnRfaRRS9beKZUnm2/LONw/RildPGm6AWb
	1Xrs+ApCzrFnHF90b3hnQM67DVqTNlch+i/H/E+hsGA4maFGHB4HcWqVpAIqjWbXU55nZrG1Cgx
	wVNg7NDylbDaiT75tbI3LB+M1XTMg5DJd31wFRFXexBntYa012xfe3wNGZwlS1Rntlt0cBDqMJ1
	LVpQrfTHTYTkrmSuMyTzWzOX2gibIF9HNqyFzxxHtuVO3VyyccWTg/rJC7/ObcnDrt0BeKss3ZG
	c5j/0bxza46W6jkyuqAxTgcqWpaSWqEqcDBeSqP+iD8hQ9M05m9KJ3N2wwJ1mGWRjD3A70hCJYl
	faqC85/UW0oF1pRbrtKst2BNAy08QZAsMsw8GihszY/m04P2Dl5pLWxw==
X-Received: by 2002:a05:7301:2f9b:b0:38a:9f3c:3daf with SMTP id 5a478bee46e88-38b27894a29mr967452eec.16.1797912446578;
        Mon, 21 Dec 2026 20:07:26 -0800 (PST)
Received: from [192.168.1.16] (host-127-14.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.14])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38acc1ebbedsm8163844eec.2.2026.12.21.20.07.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 20:07:26 -0800 (PST)
Message-ID: <0286fc71-fcb9-40df-a5e3-cd24a581b53e@gmail.com>
Date: Mon, 21 Dec 2026 20:07:25 -0800
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: Missing from stable Re: [PATCH net-next v3] net: starfire: fix
 ioaddr sign-extension causing ioremap() failure
To: Jakub Kicinski <kuba@kernel.org>
Cc: Simon Horman <horms@kernel.org>, Ivy Lopez <skunkolee@gmail.com>,
 ionut@badula.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@google.com, pabeni@redhat.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20260908124119.GW40544@horms.kernel.org>
 <20260909002829.224639-1-skunkolee@gmail.com>
 <20260910094328.GR40544@horms.kernel.org>
 <62aa534e-718f-49fc-a9ec-ebe7dd22cd5f@gmail.com>
 <20261217160024.205fbc9a@kernel.org>
Content-Language: en-US
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
In-Reply-To: <20261217160024.205fbc9a@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/17/26 16:00, Jakub Kicinski wrote:
> FTR the bugzilla report is from 10 years ago. I assumed Ivy just
> pointed an LLM at bugzilla and doesn't actually care. Hence no stable@.

Hi, Jakub,

Good point.

I didn't notice that the error log was copied from the Bugzilla report 
and assumed it was another report of the same problem (as we get 
sometimes from people randomly deciding to see if old hardware still 
works).

Ethan
