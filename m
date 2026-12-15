Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363869;
	b=iM7KRaPrffMX3l4jjuqvR7v11GiVkh8VPfJe/ziw4TSZJyLA5epU/mG7xMnpWsHHAGJa
	 C03r5tJK0rxGH+vwjceDgpSPzqZ5NPQwobAbg+DdmfgE03bywd1yJlx0SNlPspz1hmLy8
	 YMOuV5ZMS2mVM+2dGkauafBu+I8xDUvrlT54GJJ4VLfEa8l4zA0k1iwx3c02oLeWFq41H
	 hu920LyElUSA2+B2cuwU8xnYwYJO+GZcXq+MI6YFDaQJhbW3ZF8ucKDcvHbxOHQ6v4fak
	 kAlkfAg5R3ObKbl7jsB6aSovke6S0ZPTH52bwAYBhDOnKsZDwKsN7BXkupAeMV7rsNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363869;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=WrCYdc8m4EZkdB/dzw8RyWEDZTyvylWwLVt+yaJ2zh8=;
	b=euOp2qzvkci+drwmRfStsO7dNWyIYss9pGEk0+t17B9FAFIaDK6GxSlBBi52y5WAScuI
	 r+9z93kSVu8P7rjvs+4fSgmYaSCvExLRJNk/EQFJdiZ7w4CRmbTOd7DriEmlV784aKUOQ
	 5uSgqReCsIYiVG4i7GsxldfIlMCbCbALJc6dAxt2xLjmlRifYgC3/YNa0uzSH5IGlUMtj
	 wPUwkACgIaMg7k2L0sy49nR+X+JgXilzLUk8uH0GW7n2BFjwyR280mTZVjV/gwvpmbBfW
	 yhtOe5utwLpvJWzsbptdXD7/mIvJXg+zsv2spsC9hEG5OseC92GIVR/TeIcXnMH6ppQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=RfGZAT8C;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEF2360A2601
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 19:44:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEF2360A2601
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=RfGZAT8C
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso1014048f8f.1
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 11:44:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797363867; x=1797968667; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WrCYdc8m4EZkdB/dzw8RyWEDZTyvylWwLVt+yaJ2zh8=;
        b=RfGZAT8CdyxJ4IgP1cL1WB881gHSHSVlnvkp00lUDonbO1gnW6XBRliq9WVUkqvWd/
         vaWIZyxIywthQghJbg+sZ2jfBuTqaQGqbxF66OHqp9dJ5DluBU/KONNNKUX/K3+3DiRL
         1ztonWvgmx98hrEzPhyKLdUkaHf22hxYqBXIQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363867; x=1797968667;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WrCYdc8m4EZkdB/dzw8RyWEDZTyvylWwLVt+yaJ2zh8=;
        b=gS4+JUPy9AKEHH4mmk0lW9OhmQomzMJNmqllQQ0yaqVhJ89vyftCNXRlM9reyvEMj7
         EvSsuUHs1vY0auWp4F+wdHW4v1qslMiasGm8mMHte0YEDQBoToyNuzibgfW46xS3fVPB
         vhYmgUPK72a9OTJfdV+Zjg9l4QbCv/zx7k++KhHEoOQtz7rnQ0u8R34lyUsJbZ7YqdBz
         0voUWBjlCjCM4AENpxMMlyczdZt0OIjCDvpRnBqETVUwLrnlEEi/eNij9G+NQEXfjoK8
         tVy+7TZifjKeSPKJh1opaJLCCdaR17sDN47Oqi48UOFOjKUxi+sXIFMoeY5J+OcoV+nW
         WCPg==
X-Forwarded-Encrypted: i=1; AL+hErG9tItkMSu1WZbP5dsBnkqPn3VQQcNH1ESEzS7yz6zQ7IxwoiXrBvArpFWCXd52JBdCKrBH/8g=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvPac+KPPvckTQYz1dtjflc6OA57TumpZv2c+xb7TvD8j6stKY
	ATNULsNaBaCuYNlmTGTyhPxwIAWkb6fHFiMUazhairuG/7CgfEOKr6hjo4pXBcdXG0Q=
X-Gm-Gg: AZFdTZfj8U/595DAOfGgf+Q/W0qolcuq2BCsJPsPhvXIMTt+IiTXqED4k8pssANEkNs
	PGxPDUFdeQxTJGrB9G3tNvLUfD9oDB9ezbfcQgBzR0H/JB/JM1QB8HNXIO50ZuZpbsshgYfulBB
	NnkIA+FpSNBdFjt0YUKfkrRjKyhcO+RwznN20maeMNRDqoSp4ZUPlnFaUb77eP1SwtKRHUMCl7s
	6oZXPdW6up1IJYGr7tatQReiJP7CgxJBmK6ey9Ynf8rKqf0yklY7c8V4omlT+I2YeOI+hFAgKki
	ljLUsvKal9HD2gQtjBtd5Xtmrj5Cln10Zq0B7V31DJJKhKfAORw4jl2JPxqO5rzwjUvJIHYnWvS
	pBut49q4ggZWXA8MZYI5UjP2wYCuuO50Vfan8KMdZ93zDCEZf6EIX03exj+pFw/bLsbEF/22x6F
	0zKCHC9glsKzt6v1wUbafOmaALoj/gleZgkF4rAIgXL2ntnnAzrN05T+KCPjm+Yfq0PE72o4P+O
	qin8tosDwma/HIQPyjTqDyErgTfYGY3LlKI81y7Es7GkSq4SjAB8XyNZPXdfLE1JfyBlCVI9mqE
	+TiSvTJzjP2g1NlLqplgeJcAqmGAWMRKxZdXFk94lQmNH2IDuhziIPwNkzbQzhwmE4kNkwc3ZyQ
	KL0Ez8rLnE2lK3xKVHrv5ALM08qqxxlN+/LWIDnMsv0S/JcklYeU5z8LmQLERV3HJgZ9xABBa2o
	xX8nAMFGiH0+KrBE2xVjFIWD5SeeYEUqQSlJzhd6igGTaUehJqM5aUFEUMoVirecPfBOvPjtlgl
	NA4NagKfGsGQt22hypLkN3Pnharo1HfOAQeUsQgakQ=
X-Received: by 2002:a05:6000:4508:b0:4e8:8dcf:f279 with SMTP id ffacd0b85a97d-4e905ca94bbmr5203353f8f.22.1797363867320;
        Tue, 15 Dec 2026 11:44:27 -0800 (PST)
Received: from localhost (host-87-1-29-97.retail.telecomitalia.it. [87.1.29.97])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848b205sm563228f8f.1.2026.12.15.11.44.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:44:26 -0800 (PST)
Date: Tue, 15 Dec 2026 19:44:24 +0000
Message-ID: <9b72dfbf3f2482e0040b8a126ac51c8c0a522bab.1797363782.git.chris@chrisdown.name>
In-Reply-To: <cover.1797363782.git.chris@chrisdown.name>
References: <cover.1797363782.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH net-next v3 3/4] docs: netconsole: document console_name
To: Breno Leitao <leitao@debian.org>,
    Andrew Lunn <andrew+netdev@lunn.ch>,
    "David S. Miller" <davem@davemloft.net>,
    Eric Dumazet <edumazet@kernel.org>,
    Jakub Kicinski <kuba@kernel.org>,
    Paolo Abeni <pabeni@redhat.com>,
    Willem de Bruijn <willemb@google.com>,
    Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    Gustavo Luiz Duarte <gustavold@gmail.com>,
    Simon Horman <horms@kernel.org>,
    Randy Dunlap <rdunlap@infradead.org>,
    linux-kselftest@vger.kernel.org,
    netdev@vger.kernel.org,
    linux-doc@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    pmladek@suse.com,
    john.ogness@linutronix.de,
    printk@lists.linux.dev,
    kernel-team@meta.com,
    Andy Shevchenko <andriy.shevchenko@intel.com>,
    sashiko-bot@kernel.org
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Say that each target has a console of its own, called netcons_<index>,
and list console_name in the target parameter table as the way to find
the console of a target.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/networking/netconsole.rst | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/Documentation/networking/netconsole.rst b/Documentation/networking/netconsole.rst
index 82b5d169d200..efb1ed6eff40 100644
--- a/Documentation/networking/netconsole.rst
+++ b/Documentation/networking/netconsole.rst
@@ -141,6 +141,7 @@ The interface exposes these parameters of a netconsole target to userspace:
 	transmit_errors       Number of packet send errors      (read-only)
 	ratelimit_interval_ms Rate limit interval, milliseconds (read-write)
 	ratelimit_burst       Messages allowed per interval     (read-write)
+	console_name          Name of this target's console     (read-only)
 	===================== ================================= ============
 
 local_ip is optional: if it is left unset, netconsole derives a source
@@ -148,6 +149,13 @@ address from the egress interface when the target is enabled. Writing any
 value to it, including 0.0.0.0, uses that value verbatim and disables the
 automatic selection.
 
+Each enabled target registers a console of its own, which /proc/consoles
+lists as `netcons_<index>`. The index has nothing to do with the name of the
+target, so read console_name to find the console of a target::
+
+ cat console_name
+ netcons_1
+
 The "enabled" attribute is also used to control whether the parameters of
 a target can be updated or not -- you can modify the parameters of only
 disabled targets (i.e. if "enabled" is 0). The two rate limit parameters
-- 
2.56.1

