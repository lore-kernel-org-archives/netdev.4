Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797392175;
	b=CDJWfipkfAMw5NRJXkBZ+Fh1FPrmsgg9ldCSHEqGnTmX4FWoxb+rSKH5RiQUX1VSWrpB
	 6LsMJ9incdqdo9JkNTktKwH0uhSDT+XTvGZT+47qx8AKrT2BEoPxM8Rn74EzsqBGLrnKf
	 6jSclVpTEB6dkVP79JRGndjmFT1S2Rq0IBiDFtSA7Gh4ybZZ8PgoaCC3RlO5YOBGM2tME
	 Zmkgw4gGF1ev28kPeseqQHyLtlCZaSCwZfvYPbh0yS6gw7PjT/4FDYx3UTSttdjYCyXSk
	 dtH7Qt053nVJbazWE+W0xRYHT7kE+rEeOMZNkWENyZnRUEKA/qxommb+1XqQ4v00jww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797392175;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=/hsmIMf2F0UQy2tiX4MbxLaceSGsD7f1VexsMtZRkpk=;
	b=2aW5e7X8P0GwI8DczcFrPXkhaLiTfjBi5jB7NaNPyTek4nZsO/vKKfYidohcmG11ZVZB
	 bkYLH2ZSbINB5dIi3krU4SafmHCFcppXUn27Ur03WgcTYjkcF3NbUG8gDmtGONaLHjheg
	 b+IGDhCrCPdalp5YoUtEE+yE2AS27+HKb8v0gfDetg82ISkDdug5zcOBXGWcUPBgNEhR4
	 9Rgy4qe+HhKRch2uWdCAZ5wSmNTYkKn82yTUK4x3z0hY6fdj084Awd39gLwXVaabAS+E8
	 JpzVCU4P/HLuj2ID1sVB9hKCu8KEHRkwaVi9TVhajK72/lqhsyHxAAZd3qNzT8xt9XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XkZbOW44;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B24F5606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 03:36:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B24F5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XkZbOW44
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-389abda70cbso2437619eec.0
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 19:36:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797392174; x=1797996974; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/hsmIMf2F0UQy2tiX4MbxLaceSGsD7f1VexsMtZRkpk=;
        b=XkZbOW44KUzh1fvp4xBJ2lvZYiZsCTJm6GbKSdI4oZ6aHaANvp9U8pqnboJNMbHXKg
         lDfs82ndv0Ljz3Wdbpfem2dn5j4n9MN+hajbUPRFY4cScLzFGNRQq38siMSjj79Zi1yS
         eZmpE2TtEfAW805jd9keq6LQEqLu5hY43U6T/hDr2as3Acb7P1KSSvu0ga+uplGfU7C1
         MBDU8LlqWl6+lEg8kVu5XZY/LkwnTaTubDNto/QCzr80awwrXqz6HnS60sf8KndkPRz5
         4OP9gnvoFBAOYKOW8K1wE2ASYNsy5TOQtk10U+bldzLndbBj0BzptAv+G0uFrn4cX4SX
         Zb/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797392174; x=1797996974;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/hsmIMf2F0UQy2tiX4MbxLaceSGsD7f1VexsMtZRkpk=;
        b=axnrIB0ykb2+IcOyvqzXW7K9kJJPXygmPZIzZkAWagLoDYAc7ahNf/G4rP93kdabrx
         Z1G7U4jQJPd6SqxqUkf4Q279Sm1KpwCuwYe8AUJCveQAXxcOzRdOi7QOf1PgTHfC/ev0
         JSzpOfJZEaI6BgHZpFPCY8Zt4NCPh1PMSrR1Hz0LvVM4SgaIMgHC2QJlPaRiz5ROU4AE
         nz2hvxAvqR9VhyGXGRDu1CwkVgd/uf5p9OkQhKUVLIBRjQfBpNu9VlMPwXlth1RfS99D
         QNKkgonDj+PjxHbXm1DZ0TTLpv2a75NKAF91L9BfPIgbShCAIfURshSq4wtr8qmQ8REs
         4hUw==
X-Forwarded-Encrypted: i=1; AL+hErHn5s5gQ5HlLi0lmz3oIn1k2D9JILWeQE+/NvsPiIEGzyUyuoIXxLXqdg8HnphlMTSFcUBBU5g=@vger.kernel.org
X-Gm-Message-State: AB4q+uEM23CrdQ9Mx4b0mjNYHKTzXdgpaf/VnAdE2MdmyE9knf25+A3E
	hQgeCD0xQB8bDaLxfacAT+66HY8A6nOip1UyV8MKwv6rDval8zPVat4d
X-Gm-Gg: AZFdTZfeqVdhK79856aW9D9+Qg3RcYPFffOV/PpbvL9v7cR9TMRTIfhLq1pQqccuilP
	EEDjuO6yWC5sUCZf4dmo4y7vfz9t5rASIjSkiE5/Mo/o59DruBnwNzkWv9pbTHAxIZRI6Cw8w4L
	Ia+WKcRBifVBTIRSMCdgT9bOVD+Iu0EHyZkMFjIGKBaYsLKICBSzDDX0/O0XPBtqI3RAzHsGm/F
	XxGvrEGNiwhWjQEM//5/vj9h6a/M7vipxxkADa01iyeBagh6k6mDD7gNImwetYS84lrhpXa4KE3
	rngkivwn0TlSQR2xy8I7oaTmQ9zo81BxnqjZ6r/opvadMJygncEcRHxOcLc+ZOEP+ygD6bmQZGk
	iojMHm/UX4Z2Nfb9irzRvHc25tSWM8fafCEGdDQl2dgd2XV/JPYb039P7hY1SvnlfGHXOEZOMZZ
	oyYl5g5WkEQthLlfw72WBgU3PYGuDc6+kpOBrsgMoZBysBSzyPKq7QWJd7UWgWf6ped4DWFcUEn
	AC3lvkXlJVpgwfREoOjIRzwAv9M5FId9gsFGidOdM/1EbsnJ5qdEAb0yHHe9rowTJmhUjvq8bJI
	L7+/2dIZg0hKFW/7bBLRCbWcyycOGnm9W9ondLRD2crPd91bTpys9M1sAFvIJ0WQfKa5Bo1fBX1
	wtCtrT2/TdxTA
X-Received: by 2002:a05:693c:83cf:20b0:389:9758:295f with SMTP id 5a478bee46e88-38a5430c8aemr1707635eec.29.1797392173424;
        Tue, 15 Dec 2026 19:36:13 -0800 (PST)
Received: from ?IPV6:2620:10d:c085:21d6::134b? ([2620:10d:c090:400::4:1fa4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm10039776eec.8.2026.12.15.19.36.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 19:36:13 -0800 (PST)
Message-ID: <3901e8f6-3aa5-4418-8280-8892fb29175c@gmail.com>
Date: Tue, 15 Dec 2026 19:36:12 -0800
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
Subject: Re: [PATCH iproute2 4/9] tc: actions: stop after a failed get or
 delete
To: Dave Seddon <dave.seddon.ca@gmail.com>, netdev@vger.kernel.org
Cc: David Ahern <dsahern@kernel.org>,
 Stephen Hemminger <stephen@networkplumber.org>,
 Jamal Hadi Salim <jhs@mojatatu.com>
References: <20261215200559.1930298-1-dave.seddon.ca@gmail.com>
 <20261215200559.1930298-5-dave.seddon.ca@gmail.com>
Content-Language: en-US
From: Mohsin Bashir <mohsin.bashr@gmail.com>
In-Reply-To: <20261215200559.1930298-5-dave.seddon.ca@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/15/26 12:05 PM, Dave Seddon wrote:
> A get or delete of an action that fails prints a second, wrong error:
> 
>    # tc actions get action gact index 99
>    Error: TC action with specified index not found.
>    We have an error talking to the kernel
>    Command "action" is unknown, try "tc actions help".
> 
> tc_action_gd() returns 1 when the request fails, and do_action() only
> stops on a negative value, so it goes round again and reads "action" as
> a command. Return -1, as tc_action_modify() does. The "Dump terminated"
> path in the same function returns 1 too; change it the same way.
> 
> The exit status is 255 before and after.
> 
> Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
> ---
> With action_errors.t, to follow in a testsuite series, the 7 rows for
> this fail before and pass after. A get that succeeds prints the same
> as before. In a batch the extra line is gone too, and the lines after
> it run as before with -force.
> 
>   tc/m_action.c | 4 ++--
>   1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/tc/m_action.c b/tc/m_action.c
> index ee6d2aac..0372b4e0 100644
> --- a/tc/m_action.c
> +++ b/tc/m_action.c
> @@ -696,7 +696,7 @@ static int tc_action_gd(int cmd, unsigned int flags,
>   
>   	if (ret < 0) {
>   		fprintf(stderr, "We have an error talking to the kernel\n");
> -		return 1;
> +		return -1;
>   	}
>   
>   	if (cmd == RTM_GETACTION) {
> @@ -706,7 +706,7 @@ static int tc_action_gd(int cmd, unsigned int flags,
>   			fprintf(stderr, "Dump terminated\n");
>   			free(ans);
>   			delete_json_obj();
> -			return 1;
> +			return -1;
>   		}
>   		delete_json_obj();
>   	}

Reviewed-by: Mohsin Bashir <hmohsin@meta.com> 
  

