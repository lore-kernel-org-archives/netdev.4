Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994985;
	b=MQAbMzSgOLt3wHpOtR9y5rOnYxL16eF+zyQETIbuZt6NP4zCSfl5IYnPk95EUL2LW76J
	 S8O6FLw+C35QJqxkqG9bcBbhLrYvdJ2lN4gOzCcglqApNnZtH3j2dSw33ZqXqYK+zmPkj
	 e2xptVlz4x4iajHUoFC2FbdvOeY7xbagoY10VPWRaZYXlAON3FoqyYcyXo1EWcJMgTnjN
	 9sfwGSI47g7VqDU/7jWyEq0p7DhANuuvWETkWUOGhs+0BdBLw/pYba4/Oqah4gne9aq2I
	 /nrDFloHrc8l2GVdTEs8wN4zgedaFISpyRmWsRoPe1AtUs69xcyf7o8WcsxmIxnMkbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=rCctpLZr7iIZaBbnzjYLhE13sTsJQHPux42RmKjbTIQ=;
	b=G6goDGk4fdF4/3LCodwfj+0WZ6t9HHhA1giwLN35+SYCxG7yx6vWrHfZ2q43crCo6qbD
	 z4l31n8BFKPFZfsGJTWDU7bPhLVc+ylE1kZhIOManNAVFG0/WPA7nGIuzRnCNVezOFpmU
	 FEELvRjKHQJ8TqJUVVLH2KI5LgWUzrMKhMJE5mxYpd95pzskWD8q7qKthrd7oInoradFY
	 G3MPNviyxoIBVNQegjePsaUViStISMh34c8gbsoj8v2MWJ5LujUsKkY7smxgKpigJr1tj
	 INFuKk4Y7AewPLAMK19OxSrGuGHopHOLdgiJF4N3Cf6Z/DKPtIZeM9gUGIPZQMzIJ5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HHYcmtmT;
	arc=none smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CBD6606A33A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 13:16:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CBD6606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HHYcmtmT
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3b02ef6d489so9767241fa.0
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 05:16:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796994983; x=1797599783; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rCctpLZr7iIZaBbnzjYLhE13sTsJQHPux42RmKjbTIQ=;
        b=HHYcmtmTgpEDukEIikdE+sUMpYzybsqMVwtClhrMYbVZ+f5LpPL1b7QHYaJb7prUUY
         F48gqgyWuB41qIEXnaGpa+ePuhH9i9QfwuVRQ64nTwAEV6hRe2WmBnB1XrqrIpWo212x
         +YwxAIGkVVT15gZPFVEsd5J0JxdOGcemZ8O+SF849jvtiavRMNJVk9ahk5QkK+UElQER
         CWTGEaKo68HhKiUA0K4Xj7L9E/xrSTdlzy1fR9OYCPrHRjrwxccRscEeS5VcQwqby0tY
         UNkNDeHXy8VHLm4cehn1OC6QoZlZ1iWY0rtpSz/Tw97hdSCeaAq/Jjr5Am6Mgr5NxTUO
         j8LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994983; x=1797599783;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rCctpLZr7iIZaBbnzjYLhE13sTsJQHPux42RmKjbTIQ=;
        b=LGdRSrJsRibElYL7T4feNWkNe8k9buMCzgEXA883KtC0eL0Dk+YazfEc9Ggvg9wlLS
         3a3cIc0t4Oky3cNFnzyuzYpREWOb1k9KqZ96dm19GRnlYz6qa3U8h6M1XRikUazSi+gM
         oFycAhagXmOjKWP1IYe9ZGyUcvKO06V/cRiOSG2sP9Rl+sbGRjPg1fD2UtbhLxWe3j2X
         unjZ556SFAwT4m8oSJRGGNcv0LgU9+jRCZqgUjDVFjUc9SgmKsCJimW7Ehd2qh9MRYH0
         0T+0wuoGhwZnE8cYQscV+BQS9ZmpichACpxjEpx9bKuoX/m85iqObkxq/cJ383xGwwTR
         XWsQ==
X-Forwarded-Encrypted: i=1; AL+hErGCqEi3penZUEryZjrAwohc5AP0UuV5Hf7MNmtjNmndaYhqwfVToaH+TCCdc9GPD1rJAF2wkZI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmhqws9IJab4f36OXRUrTzkoHJOX735aRF0mziCeuMAz+Rep0/
	FNvgw/wkoCSz0ydYlX5cv0v5Jn0ZgJm2SOdUYMFRoeB1Ge1V9vtjQKvt
X-Gm-Gg: AZFdTZeSd8i1q3hbkvnE2oNa1TZwRyuOMhCrWLelugpuYJs2U1ICctVMoxh1Kf0DvOV
	4bV5UqoLfoX8dj9XOGyEXrPHMIHT4ez4VmPQn/J84JBbQ/XQWZ9QymuB7N7TlRS2PGYlrrcuPY9
	fW3HY8n9KG93F42hHe3EIuU4Y+kdB81PbyR9YrKBhIYs/LMQcCW47jTLELvQ38KWmt2rLkvMCBR
	IxhDxzCUVl0PCaoi+6iwm7OyzkRlYEhR4xHrtmnBGrW3HLbrg79Dh/ZCPXe2HrcYgAI1XOf5CXX
	xB8VvI4ht+TN5Fozvbwd3ISvjpc27TOkBFOM4TCswLm1iDBhehQmTt1uIbmYWbNM+4jIm8bczG9
	K795KG5/fWtRwNFkqJVIC2m5dTWtfNjpXe1fsPw36rrKIoESWZKP92d6qTAGWUA5fieWe/nVygd
	l/EsLGbDwfnpjAP7QyI2Di4cbztWsKKH69yQTeP89bXWlJ2dLAzX66RzUGuJq2KBDnLgMXsjRY5
	wWEbARLF3xPpoNF78D2dLuZiKenoR3ZpPj6BRohDbNL/vb/SUvzBpyJrm+JsXdPiW0TlROsNtYy
	+JrtlEWl/ko8tpAAYG3rAQ3qGaCfmWIkeMiFaTSZ+WFTWPQWWXgbqdWpe2+BE3xKUtOTKK5o6Wr
	Y28mBiAYC6LUmanP5Py8EYj5nznOk2TVvay/3SFZKolWPUt0pIm4qICVy61W1PGP4qQTa9YUMWs
	zAHSZc4RrJgC3+MSWqV89iZuDInrSvOIPMnMGIkmkRdgjPug==
X-Received: by 2002:a05:6512:b9e:b0:5c3:94a3:883c with SMTP id 2adb3069b0e04-5c5054a1382mr699421e87.4.1796994983100;
        Fri, 11 Dec 2026 05:16:23 -0800 (PST)
Received: from ?IPV6:2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c? ([2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c504a20511sm543388e87.41.2026.12.11.05.16.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 05:16:22 -0800 (PST)
Message-ID: <27362b48-fb8a-4be9-99e5-0f28cc6f5265@gmail.com>
Date: Fri, 11 Dec 2026 13:16:20 +0000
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
Subject: Re: [PATCH] io_uring/zcrx: reclaim returned fallback buffers before
 ENOMEM
To: Jens Axboe <axboe@kernel.dk>, Juanlu Herrero <juanlu@fastmail.com>
Cc: io-uring@vger.kernel.org, netdev@vger.kernel.org, stable@vger.kernel.org,
 linux-kernel@vger.kernel.org, Yedidya Feldblum <yfeldblum@meta.com>
References: <20261123-b4-zcrx-fallback-reclaim-v1-1-17e9202cbc77@fastmail.com>
 <axbrxm3vDONVez0e@devvm8761.dkl0.facebook.com>
 <842aa028-26d2-4629-b48c-57764d43c790@kernel.dk>
Content-Language: en-US
From: Pavel Begunkov <asml.silence@gmail.com>
In-Reply-To: <842aa028-26d2-4629-b48c-57764d43c790@kernel.dk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/7/26 17:29, Jens Axboe wrote:
> On 12/7/26 10:25 AM, Juanlu Herrero wrote:
>> Hi Jens, Pavel,
>>
>> A gentle ping on this patch. Is there any additional testing or info I
>> can give to help with the review?
> 
> Queued up now! Fixes looked wrong to me, I changed it to:
> 
> Fixes: 825f2764919f ("io_uring/zcrx: implement device-less mode for zcrx")

Let's not change user behaviour without properly assessing it first,
please. It doesn't fix 825f2764919f, the very same commit explicitly
says that it's a user's responsibility to kick the queue.

Juanlu, is it an issue you've seen in the wild or is it purely a NODEV
enhancement? I had plans to improve NODEV, but for now it's a testing
feature, and it's better to avoid changing it in a way that might
complicate optimisations for the zero-copy path. I'm not strictly
against the change, but I wonder what's your use case or issue.

-- 
Pavel Begunkov

