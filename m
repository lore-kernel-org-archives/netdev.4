Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797203141;
	b=QWwKOhuagxUAsMPUwHZx3q6hfEVx8Iv6x/L/uwdLA07lVQBrsLa5HLOr6Rqw6Rq7IOL3
	 i2e/Mff+Z4L+oeUT/U8BXziH2CiywT0R/sGFhAhud8QdZZK1E+nBXgXXhEj0nFIOPZsvk
	 cJ6szAcff6bTYVpPTJBWB8/1q6LLXA2ojiVqaasuz2/17EQVXHgiFNC1mH3xwmSagoIpB
	 HL28WNDo5hRESdHN2E34ql9WSdm1cs/fTajnWTMBRJNTLQRwh2hbW+zrTI/SiLipeGETj
	 XmN62tSEAU8Jv69pt8ufuYFXMiHSW42L5ja8rY6CBEvsw2PK29+q+yXBeUcUV2yfV8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797203141;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PLUyE+X072tNkyuWMZoGSnjchH3O7B7hdyHurdRZA8g=;
	b=c9n7MImarRTCkUXN54g8SH0ZcVXrEl/NgiW7COzqrAW04Rvcl0fvD0anXN7Yq7Y4HF9E
	 givw6fUaaBqisrvnXWLSg1m/KJJHLQ8yXpmcFquBenfL/cgt2Hq/uaU7OesktJgkiuw3T
	 rJiljUf0XSWPpW6EASIXqqU3kUxnOzygCppmCPO2/Ua63XPDdgbUGUcH1nsqFZjNcT3rg
	 zwSD8b1EHPNorSmRxrTTKPnB4td0UHCO9KGzrZ/XEU0q7RaA1ZNArbIOfvMKDxzOpiHsT
	 fcS2/G0QnN8hnkvxi22zSBPAqMlKPAv8lMp6mGkclKiclgK7eRRgbyUS7leKvzOCRrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0WkrhY86;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52826606A688
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 23:05:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52826606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0WkrhY86
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so4803679c88.1
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 15:05:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797203140; x=1797807940; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PLUyE+X072tNkyuWMZoGSnjchH3O7B7hdyHurdRZA8g=;
        b=0WkrhY86QUqEP6n0VsLeFMrawobe5XWH9FxEdgOwkS6FLSrB/2GGZcTDT9OQ2/Bdry
         QgFjER4UZn/a5yBFw3SLU+ej6PveJeuPhQfHwsOmpCnKJfYlBQFQadRubhTiprTCvp+/
         MxCqJI5evUTxxF0DL8obZXYpIkzSApxCmCbaI+e2egrZ3y9B6zM7NK5g7GrAUk8O5DBJ
         cqmQhwMJu/uCppTy8SaipEGX3EnvIhAO+YVVfn4RWYdy4N2HSl7PXrl06H+WGqaVa0kG
         E1HTcsWbUiB2AD2hPXxfkQwSeGggZzcqTZYDQHTTBfVSTvCyvURmP/n8dGdoyBJGNwFU
         zrWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797203140; x=1797807940;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PLUyE+X072tNkyuWMZoGSnjchH3O7B7hdyHurdRZA8g=;
        b=EJb8SVV55PPjSFUGnzuE2rB2SmA2pS7SeR2SgWxT0frMf6yT4/lYIuGVc9sUiJp1co
         3uBPzVRuBpnKVDdrXLaTFgYrYGmt3fIiEsoJVd7uh9z67QLvVOlm7d/LLUgPm5ychE5E
         fatFW/9o43kUdkaK5/KuNFZuyQF9bt6C7RI4VZl8fH51DSj3L1nTh1DzvVbJC4fByBH5
         d4S9FhIBk+jwHF66MIUYJ7bUkohEuUueQquwYfASI3l8d+kk/PJoYVgrhTliIAvqrEXr
         e+SGmQtbBXprwV2j/iOWqQ845eSBkfzizwp+F1zUhXbcAjPFBS03mL+cdeyj3MOXOXCu
         6jYg==
X-Gm-Message-State: APuU4Z9+8/sSb+CvcEX/HLjMHgPkKWZpg3gkSMtqPsdPHmvO203RWWSv
	AWT3GhGraXCUOBVyj5o8ILwZlipH13eCSTphfrec3u6uLGSME+u48AxZCNr3eA==
X-Gm-Gg: AZFdTZdE5yJIAP9JG4GQB3+//hxvKOc1JVAve2Ztp18N5vWS6AMI5e0MeE30u5h/G4c
	cI0G7/og0GvJD1WveelUn75fQJ2auJw3969a/4BwDb46KDuFC5XqD/+X4oeaaA9AvMq9VMDYMlQ
	oPHnWOewh5vtzYTLIcDysN8Rj9j2TNW4/XpZBiVEC+Spp2SOSx0NRhMY6OB/DhgngT9eFVU5Izp
	9EwmycBgRGY/piLgO5qQHj/ey2lHsoBhBvTD1ZHS2CbmRU/ab89YCzDPavUlZkLrrgcB1vgAwzS
	Evu/R9exsx2Rfx0MFMDiVSu5NGBAXISrwFgDDYbbdZYwnRVDiMlgf8qk+D1zmlgvzTlJvZAxarx
	IoymVwFG9EbGh37+qMV6PbMyOhsjKe6PrNP+Z1SAaNUUxtMhPlvV60hnhSMkgycav7NVPFey9JY
	Zua+Qf03hMdx5xczmrElRePtMRCoPRu5Xea4LzMa8IO9vzxDpv3y1H+BkQDVSFjYneD9lVNFiz7
	WoB6xZiAivavaeZilAbKfb5e3grpI+JnOx2cQBjw+l8YYjjqsfUZu+jZUuPdSQkd8GuvqFnmvxX
	Cm1yzUstPRJ8Dxw6F8ixa3SmNzxxb4hfsAhsdPRbzKjtoQMEsUctVF7rHTHF/Bhb3zDEIdsCK8e
	+rlSjrWwWm3PvSF3K/uLq8fer4UFwqDUAmGeQbA4JlyUzqA==
X-Received: by 2002:a05:701a:6990:10b0:1b6:cd9:aa5 with SMTP id a92af1059eb24-1b6252f02f6mr3022655c88.41.1797203140515;
        Sun, 13 Dec 2026 15:05:40 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:f1fd:eb00:2fcf:8370])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622149410sm17902188c88.10.2026.12.13.15.05.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 15:05:40 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: David Ahern <dsahern@kernel.org>,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2-next 15/15] ip: macsec: refuse an address with no port
Date: Sun, 13 Dec 2026 15:05:29 -0800
Message-ID: <20261213230529.2107201-16-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261213230529.2107201-1-dave.seddon.ca@gmail.com>
References: <20261213230529.2107201-1-dave.seddon.ca@gmail.com>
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

The SCI of a macsec device is given as "sci SCI", as "port PORT", or as
"address LLADDR port PORT". With "address" alone the address is read
and then ignored, and port 0 is sent:

  # ip link add d0 address 02:00:00:00:00:10 type dummy
  # ip link add link d0 ms0 type macsec address 02:00:00:00:00:09
  # ip -d link show ms0

The command exits 0 and the device has the SCI 0200000000100000: the
address of d0 and port 0, which "port 0" itself refuses.

Refuse an address that is not followed by a port.

Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
This changes a command that exits 0 today: "type macsec address LLADDR"
with no port now fails with

  Error: argument "02:00:00:00:00:09" is wrong: expected port after address

"address LLADDR port PORT", "port PORT" and "sci SCI" work as before.
"ip macsec add DEV rx address LLADDR" with no port was refused before
and still is.

 ip/ipmacsec.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/ip/ipmacsec.c b/ip/ipmacsec.c
index 37506a6a..33a73493 100644
--- a/ip/ipmacsec.c
+++ b/ip/ipmacsec.c
@@ -282,6 +282,7 @@ static int get_sci_portaddr(struct sci *sci, int *argcp, char ***argvp,
 	char **argv = *argvp;
 	int ret;
 	bool p = false, a = false, s = false;
+	char *addr = NULL;
 
 	while (argc > 0) {
 		if (strcmp(*argv, "sci") == 0) {
@@ -307,6 +308,7 @@ static int get_sci_portaddr(struct sci *sci, int *argcp, char ***argvp,
 			ret = ll_addr_a2n(sci->abuf, sizeof(sci->abuf), *argv);
 			if (ret < 0)
 				invarg("expected lladdr", *argv);
+			addr = *argv;
 			a = true;
 		} else if (optional) {
 			break;
@@ -323,6 +325,9 @@ static int get_sci_portaddr(struct sci *sci, int *argcp, char ***argvp,
 	if (!optional && !sci_complete(s, p, a, port_only))
 		return -1;
 
+	if (a && !p)
+		invarg("expected port after address", addr);
+
 	if (p && a)
 		sci->sci = make_sci(sci->abuf, sci->port);
 
-- 
2.56.0

