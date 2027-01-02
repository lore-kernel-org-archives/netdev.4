Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=208.125.0.237
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798912386;
	b=KFEuuVlf4tac+Tm5Ey7/HJTYhkl5g9ScP1QKbXUzq5ZloYHOLUc+E/u0gjtS228khKgQ
	 Or5gQrYvMYfsB2MQQVmI77MDfW/zQjZ62wz+t6+r/EzGL3LZ1XC/LXKxqmvPBxt9dWsNX
	 CPmEeQTHxKcwEartfn8TmkcMJbo+kc5k9UToU1yE0Xe4RpTGy9uEZv7nDGXnYZ5mqhUxl
	 +jPdjAz42NSFArslVc1H7c2/1g+OsRLQwanSLF4+O/wX8b2a8DPkTrVRxVgC6cGqQAS0S
	 fhUC/o6xliT0VnoMnv45b061oGZGm2tST9fpBTkgHjVr0UmTUI5va5exGv9OvH5xfkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798912386;
	h=DMARC-Filter:DKIM-Signature:X-MDAV-Result:X-MDAV-Processed:Received:
	 X-Spam-Processed:X-MDRemoteIP:X-MDHelo:X-MDArrival-Date:
	 X-Authenticated-Sender:X-Return-Path:X-Envelope-From:
	 X-MDaemon-Deliver-To:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer:X-MDCFSigsAdded;
	bh=IMlqu2EeWUHnz7hOusvwd93cbMom1P4Rb6+JP9sHjhk=;
	b=4QRXmEWOAcTHkTwEBsGMqYQWsrQHFYP/NmBapaGz9pFN22bQA3kXqdP9aWOY991wYEvt
	 aqKvXwbj+4nB4GRATIJ5ABimR52K3VqxJtSt8vpS/miQrlCWyEYBvaSMD6vMA+7/iViSJ
	 Og+xhlcoRw3awzZfuBI9/8JLPmZePHlSvLmMs/xyJNZ4WLInVE6VZGLcxbPjT9movy4AK
	 LS9zymjTjXxTALE7/OHCmC4fTb580LcUe7sp+QmWzHYOJV7RoITStiMy2Y0Zinj3jmZCF
	 XmCXkShhpxhfEYZmgAZYVLW2zcc1VmYvlREEDDf9GgSE8milHECziSu9AclVHrYlbAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=auristor.com;
	spf=pass smtp.mailfrom=auristor.com;
	dkim=pass header.d=auristor.com header.i=jaltman@auristor.com header.a=rsa-sha256 header.s=MDaemon header.b=mX8fCfKi;
	arc=none smtp.remote-ip=208.125.0.237
Received: from monticello.secure-endpoints.com (monticello.secure-endpoints.com [208.125.0.237])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD189606A31F
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 17:53:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD189606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=auristor.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=auristor.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=auristor.com header.i=jaltman@auristor.com header.a=rsa-sha256 header.s=MDaemon header.b=mX8fCfKi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=auristor.com; s=MDaemon; r=y; l=7625; t=1798912342;
	x=1799517142; i=jaltman@auristor.com; q=dns/txt; h=Content-Type:
	Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	Content-Transfer-Encoding:Message-Id:References:To; z=Received:=
	20from=20smtpclient.apple=20([66.108.136.248])=20by=20auristor.c
	om=20(208.125.0.237)=20(MDaemon=20PRO=20v26.5.2)=20=0D=0A=09with
	=20ESMTPSA=20id=20md5001006096417.msg=3B=20Sat,=2002=20Jan=20202
	7=2012=3A52=3A21=20-0500|Content-Type:=20multipart/signed=3B=0D=
	0A=09boundary=3D"Apple-Mail=3D_30A9DAEE-B948-4756-915E-A4B745BCD
	CFD"=3B=0D=0A=09protocol=3D"application/pkcs7-signature"=3B=0D=0
	A=09micalg=3Dsha-256|Mime-Version:=201.0=20(Mac=20OS=20X=20Mail=
	2016.0=20\(3901.300.60.1.1\))|Subject:=20Re=3A=20[PATCH=20net=20
	4/7]=20rxrpc=3A=20Fix=20missing=20backoff=20for=20delay=20ACKs|F
	rom:=20Jeffrey=20Altman=20<jaltman@auristor.com>|In-Reply-To:=20
	<20270101004623.2197878-5-dhowells@redhat.com>|Date:=20Sat,=202=
	20Jan=202027=2012=3A52=3A50=20-0500|Cc:=20netdev@vger.kernel.org
	,=0D=0A=20Marc=20Dionne=20<marc.dionne@auristor.com>,=0D=0A=20Ja
	kub=20Kicinski=20<kuba@kernel.org>,=0D=0A=20"David=20S.=20Miller
	"=20<davem@davemloft.net>,=0D=0A=20Eric=20Dumazet=20<edumazet@go
	ogle.com>,=0D=0A=20Paolo=20Abeni=20<pabeni@redhat.com>,=0D=0A=20
	Simon=20Horman=20<horms@kernel.org>,=0D=0A=20linux-afs@lists.inf
	radead.org,=0D=0A=20linux-kernel@vger.kernel.org,=0D=0A=20stable
	@vger.kernel.org|Content-Transfer-Encoding:=20quoted-printable|M
	essage-Id:=20<75A7817E-8911-4167-9904-0BC5898925DE@auristor.com>
	|References:=20<20270101004623.2197878-1-dhowells@redhat.com>=0D
	=0A=20<20270101004623.2197878-5-dhowells@redhat.com>|To:=20David
	=20Howells=20<dhowells@redhat.com>; bh=IMlqu2EeWUHnz7hOusvwd93cb
	Mom1P4Rb6+JP9sHjhk=; b=mX8fCfKiIM7kx+4DucgFluxBSfgvsP/TextOPeKMy
	0HU5AoSoVws4JYAnQv8CdoAqfLnozz0sSH636m30GLJmH6rAWDb/ORMgInND/kOL
	acKBU8vHXxeRJ4CGHRZgUrzmPAhjDEymrfAJOJWuVbehLc5uKyCLKyfY+bvrv1DO
	2I=
X-MDAV-Result: clean
X-MDAV-Processed: monticello.secure-endpoints.com, Sat, 02 Jan 2027 12:52:22 -0500
Received: from smtpclient.apple ([66.108.136.248]) by auristor.com (208.125.0.237) (MDaemon PRO v26.5.2) 
	with ESMTPSA id md5001006096417.msg; Sat, 02 Jan 2027 12:52:21 -0500
X-Spam-Processed: monticello.secure-endpoints.com, Sat, 02 Jan 2027 12:52:21 -0500
	(not processed: message from trusted or authenticated source)
X-MDRemoteIP: 66.108.136.248
X-MDHelo: smtpclient.apple
X-MDArrival-Date: Sat, 02 Jan 2027 12:52:21 -0500
X-Authenticated-Sender: jaltman@auristor.com
X-Return-Path: prvs=1827c3e134=jaltman@auristor.com
X-Envelope-From: jaltman@auristor.com
X-MDaemon-Deliver-To: netdev@vger.kernel.org
Content-Type: multipart/signed;
	boundary="Apple-Mail=_30A9DAEE-B948-4756-915E-A4B745BCDCFD";
	protocol="application/pkcs7-signature";
	micalg=sha-256
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.300.60.1.1\))
Subject: Re: [PATCH net 4/7] rxrpc: Fix missing backoff for delay ACKs
From: Jeffrey Altman <jaltman@auristor.com>
In-Reply-To: <20270101004623.2197878-5-dhowells@redhat.com>
Date: Sat, 2 Jan 2027 12:52:50 -0500
Cc: netdev@vger.kernel.org,
 Marc Dionne <marc.dionne@auristor.com>,
 Jakub Kicinski <kuba@kernel.org>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@google.com>,
 Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>,
 linux-afs@lists.infradead.org,
 linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <75A7817E-8911-4167-9904-0BC5898925DE@auristor.com>
References: <20270101004623.2197878-1-dhowells@redhat.com>
 <20270101004623.2197878-5-dhowells@redhat.com>
To: David Howells <dhowells@redhat.com>
X-Mailer: Apple Mail (2.3901.300.60.1.1)
X-MDCFSigsAdded: auristor.com


--Apple-Mail=_30A9DAEE-B948-4756-915E-A4B745BCDCFD
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=utf-8

> On Dec 31, 2026, at 7:46=E2=80=AFPM, David Howells =
<dhowells@redhat.com> wrote:
>=20
> Fix rxrpc_propose_delay_ACK() to actually add in tx_backoff.  =
Currently,
> the value is calculated but then ignored.
>=20
> Found during review by Claude-opus-5-5.
>=20
> Fixes: 153f90a066dd ("rxrpc: Use ktimes for call timeout tracking and =
set the timer lazily")
> Signed-off-by: David Howells <dhowells@redhat.com>
> cc: Marc Dionne <marc.dionne@auristor.com>
> cc: Jeffrey Altman <jaltman@auristor.com>
> cc: Eric Dumazet <edumazet@google.com>
> cc: "David S. Miller" <davem@davemloft.net>
> cc: Jakub Kicinski <kuba@kernel.org>
> cc: Paolo Abeni <pabeni@redhat.com>
> cc: Simon Horman <horms@kernel.org>
> cc: linux-afs@lists.infradead.org
> cc: stable@vger.kernel.org
> ---
> net/rxrpc/call_event.c | 2 +-
> 1 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/net/rxrpc/call_event.c b/net/rxrpc/call_event.c
> index 4def732352e9..599bdcedd30a 100644
> --- a/net/rxrpc/call_event.c
> +++ b/net/rxrpc/call_event.c
> @@ -48,7 +48,7 @@ void rxrpc_propose_delay_ACK(struct rxrpc_call =
*call, rxrpc_serial_t serial,
> delay =3D ns_to_ktime((u64)call->srtt_us * (NSEC_PER_USEC / 8));
> else
> delay =3D ms_to_ktime(READ_ONCE(rxrpc_soft_ack_delay));
> - ktime_add_ms(delay, call->tx_backoff);
> + delay =3D ktime_add_ms(delay, call->tx_backoff);
>=20
> call->delay_ack_at =3D ktime_add(now, delay);
> trace_rxrpc_timer_set(call, delay, rxrpc_timer_trace_delayed_ack);
>=20

Reviewed-by: Jeffrey Altman <jaltman@auristor.com =
<mailto:jaltman@auristor.com>>


--Apple-Mail=_30A9DAEE-B948-4756-915E-A4B745BCDCFD
Content-Disposition: attachment;
	filename=smime.p7s
Content-Type: application/pkcs7-signature;
	name=smime.p7s
Content-Transfer-Encoding: base64

MIAGCSqGSIb3DQEHAqCAMIACAQExDzANBglghkgBZQMEAgEFADCABgkqhkiG9w0BBwEAAKCCDRsw
ggY0MIIEHKADAgECAhBAAZimBAJ19t4m6OTgn3OxMA0GCSqGSIb3DQEBCwUAMDoxCzAJBgNVBAYT
AlVTMRIwEAYDVQQKEwlJZGVuVHJ1c3QxFzAVBgNVBAMTDlRydXN0SUQgQ0EgQTE0MB4XDTI1MDgx
NDAwMzg1N1oXDTI3MTEwMTAwMzc1N1owgcwxKDAmBgNVBAUTH0EwMTQxMEMwMDAwMDE5OEE2MDQw
MjY3MDAxMEYyNjIxGTAXBgNVBGETEE5UUlVTK05ZLTM1ODIyMzcxFTATBgNVBAoTDEF1cmlTdG9y
IEluYzEZMBcGA1UEAxMQSmVmZnJleSBFIEFsdG1hbjEPMA0GA1UEBBMGQWx0bWFuMRAwDgYDVQQq
EwdKZWZmcmV5MSMwIQYJKoZIhvcNAQkBFhRqYWx0bWFuQGF1cmlzdG9yLmNvbTELMAkGA1UEBhMC
VVMwggEiMA0GCSqGSIb3DQEBAQUAA4IBDwAwggEKAoIBAQDKtXD1tqgXxlJvgI10FM0ZvyWukq2I
eXgVhbgOk4k4PbRk1TvrGB04QatXac9soW7yHv6RhoovQ+URaXBEpBYxOE8Tsx+XfKZNkGbWj9bE
dWgi8HPb33rf8eKFuhjx1QEv/YtD7lGIp7RhKWC5kBfvyut8o3XJmJF0hCR1m663wsttrn89dwZc
zLU4JUjbTF0ukM0DbDk55ItDB4dXnW/uRfhrVuemMvbDily+etLCWsuJjtrjRBCQ805eYRHq5Lon
X3oNLdXituSHXLKvq+uChgFN/veDHKpeBnBWmoNtOQnV8fsq5NCz/WswIACeZj+xGmZsWx7fyuze
e78ZePfBAgMBAAGjggGhMIIBnTAMBgNVHRMBAf8EAjAAMA4GA1UdDwEB/wQEAwIE8DCBhAYIKwYB
BQUHAQEEeDB2MDAGCCsGAQUFBzABhiRodHRwOi8vY29tbWVyY2lhbC5vY3NwLmlkZW50cnVzdC5j
b20wQgYIKwYBBQUHMAKGNmh0dHA6Ly92YWxpZGF0aW9uLmlkZW50cnVzdC5jb20vY2VydHMvdHJ1
c3RpZGNhYTE0LnA3YzAfBgNVHSMEGDAWgBTC1ESZoHHPSFa+DI5oOFynt/dFvDAjBgNVHSAEHDAa
MAkGB2eBDAEFAwIwDQYLYIZIAYb5LwAGAgEwRQYDVR0fBD4wPDA6oDigNoY0aHR0cDovL3ZhbGlk
YXRpb24uaWRlbnRydXN0LmNvbS9jcmwvdHJ1c3RpZGNhYTE0LmNybDAfBgNVHREEGDAWgRRqYWx0
bWFuQGF1cmlzdG9yLmNvbTAdBgNVHQ4EFgQUY4JHedU4owyskKPvw4gOjSyBJZUwKQYDVR0lBCIw
IAYIKwYBBQUHAwIGCCsGAQUFBwMEBgorBgEEAYI3CgMMMA0GCSqGSIb3DQEBCwUAA4ICAQCeOjCs
cMFctL6UG8WBsFMIOHc7MpbrX7EIvO34SGVKhrbqS1RTIBQiVVWnQ4VI6qVw/n9dadUv4o1/F23s
0uXE8/lGJAGn51kkw1xHU+0PGODOTWvAQOiPhSmaXG5xM4BgleroGggumd8fHRSKFK7DIdWcMMNb
S6LpMAOUfXYzNBvcHbAcjJMHQ7N8pNXdEQDB9c6yIw4paVD6XDE5VFhLdf6749jGqSWXpyTMjXzr
PMaDyxKiNOtsUrdT/fh8+Xx84nGpwiV9PA9/cGSAPcAc/qMBgPb4Qj9met/RUvCHPWr68Zlirgx4
8W/7TTZFhXKZg3U+zCj4ASOfLJ6WT4PPoM+eLHbB402WNMFkQDmWBH4bMqUcbQWxarMxdQ/jHKTs
JIkvg+rTCbWbDm7hgJbnPEZrJEghy69Opa9+F1HB90AQmb41N1PLZytu8pCGBJufyqjzNU0eyWkH
JCwHDLFhoCENk/vujFCmsJUSh7a6ZMPSXf3PR4TPKkcgs9JBT0dyPGHEfC/Lp9ZHTGSO6zswK1Bd
dBufYi3xqHNBO/s7ft6gpNvht7oKUhVcjM7EmQCA6t2ok44PNfeG8rJZxiDv04IruCbzLFwkPczW
S5uCIuP3PWCfVtMnUPDamMVWAr4Ui/s6fy3TZbPUAPDjFRi7zpkFIKHlCS/HIHNR6Gr1lzCCBt8w
ggTHoAMCAQICEEABnXkvjN86LuUGtUHudhAwDQYJKoZIhvcNAQELBQAwTTELMAkGA1UEBhMCVVMx
EjAQBgNVBAoTCUlkZW5UcnVzdDEqMCgGA1UEAxMhSWRlblRydXN0IFB1YmxpYyBTZWN0b3IgUm9v
dCBDQSAxMB4XDTI0MDEyMjAwMDAwMFoXDTI5MDExOTIzMDAwMFowOjELMAkGA1UEBhMCVVMxEjAQ
BgNVBAoTCUlkZW5UcnVzdDEXMBUGA1UEAxMOVHJ1c3RJRCBDQSBBMTQwggIiMA0GCSqGSIb3DQEB
AQUAA4ICDwAwggIKAoICAQDoqfW8senk2X/L7Viky0ZgZYnwlxqsE/vDQWARa1i7gZ0wRJ7ZOWIb
jYDccsGFBhCb8VLx1dershozyPcOizZ1LxAhstZhpz8KvKc4bHhu1+6ZJftmrDyAELLRu1gkPS0B
vongGBinxoTNo0XwafmS67jFRtYHe2VQSLvy0t9xRUsgdEeYgCUAnKO5eRVQMmBBNhnsTFtO5FzN
mNKnuw/TDcBbOpGrQ1FSCuOZTHw3njDtZGqiRXSruX3MCpV190CefwryeGLXCsawSz2wMQZkqtjY
V9Au73Zrqg1yDVj9KGKoRnJ8cUcg1Inxs/+Bo3xcM43y2h10yDrSWFTfvPSQhUJwYKHCYJSVQLFb
eH9vxFJeLlewivaKQMGEg8PpnjevzDu8PVVzr9gkWcLubhztussqdAPF+dvyXIYJb/7l6idZkS4N
eHAsrAtcv+UF+SGzSS5F28s376Kx35LUaJeOW4hQOjSj/118F9cyYAd2WlgGdBdaK2PSvH7aANZQ
fyEhNNMzk2GP83pHXXeXy+09LkTcIlgXr2rrXepxP+WBp+Ihu4Jh5uZWQkpGUUNqKSjxIpUJ6sDI
IgGIqSY/uBFSp2ff+4OLLS3Z+XQ9gBu1Szd3kQ8PrGXAI5DXayXjM9YppsHld3OojXhoOsLdCji+
be0mAgvbNa6AaSJcT7RF3QIDAQABo4IBzDCCAcgwEgYDVR0TAQH/BAgwBgEB/wIBADAOBgNVHQ8B
Af8EBAMCAYYwgYEGCCsGAQUFBwEBBHUwczAsBggrBgEFBQcwAYYgaHR0cDovL3B1YmxpYy5vY3Nw
LmlkZW50cnVzdC5jb20wQwYIKwYBBQUHMAKGN2h0dHA6Ly92YWxpZGF0aW9uLmlkZW50cnVzdC5j
b20vcm9vdHMvcHVibGljcm9vdGNhMS5wN2MwHwYDVR0jBBgwFoAU43HgntinQtnbcZFrlJPrw6PR
FKMwXwYDVR0gBFgwVjBUBgRVHSAAMEwwSgYIKwYBBQUHAgEWPmh0dHBzOi8vc2VjdXJlLmlkZW50
cnVzdC5jb20vY2VydGlmaWNhdGVzL3BvbGljeS90cy9pbmRleC5odG1sMEYGA1UdHwQ/MD0wO6A5
oDeGNWh0dHA6Ly92YWxpZGF0aW9uLmlkZW50cnVzdC5jb20vY3JsL3B1YmxpY3Jvb3RjYTEuY3Js
MB0GA1UdDgQWBBTC1ESZoHHPSFa+DI5oOFynt/dFvDA1BgNVHSUELjAsBggrBgEFBQcDAgYIKwYB
BQUHAwQGCisGAQQBgjcKAwwGCisGAQQBgjcUAgIwDQYJKoZIhvcNAQELBQADggIBAFMQXQG7H1R8
fZipvC7h3kWPNOa2ViE5hCjProWq2fENSYznJ3aasF4pVZFqdYwUPu14DwtIKfkhaEbewXKCEz/x
oTrHf25cKaOkLvQ8mR8q1lPBNlUDbNmYUqH9ICSMO7JZE7MxGsC9FezC8bkbC4fz6UjRJAWHizEo
L8mXf4EvpCLZDmfwO4eq7Oqu2c7+KZLUbYRq2hDs5haL4NaRE3fC2XllYwwEqiHXJVW7sKk1VW3x
7vb1ipXVTMMGpytLpIg3/roD8LOj4l6VjjRBB2ZAD43R4+1kPjICSp0YcgftQZp70pFzR7hPQNR7
52aS0SolkNQkV4/+9lPBgSSY2tdhr91mK7Eb6RlZ0cgtGfowfZCn866ZtivXmf7rdp+TuzYWZrYa
sg1Khi8ZjDPyIEIxMMtcM6a7qt47JAXXOrccak7DoK457Aa3bXRaEVuNGdTVN1t/dw0EznfVcBxO
dXz/8ZL/R13vrDhB6RYSE30eyI/hjjynTXvUM8s+J30eiA012PiKZ/rjM6fhOQ/YY5CcNELFEEy3
BdN3psGfVlHIPgqDGWujWFxUh0Jw+VBU8J4IfO/mIUN0XynA0qvGg0Cu8WmyPaBGGHKV2UVdDYSj
3Oz9vRl6jAhK0FRQnBvunfboLIGuhDk1KElvpBkAqefuAIh+8Ai0dXScYTbbBaMOMYICpjCCAqIC
AQEwTjA6MQswCQYDVQQGEwJVUzESMBAGA1UEChMJSWRlblRydXN0MRcwFQYDVQQDEw5UcnVzdElE
IENBIEExNAIQQAGYpgQCdfbeJujk4J9zsTANBglghkgBZQMEAgEFAKCCASkwGAYJKoZIhvcNAQkD
MQsGCSqGSIb3DQEHATAcBgkqhkiG9w0BCQUxDxcNMjcwMTAyMTc1MjUwWjAvBgkqhkiG9w0BCQQx
IgQglcjtDzq17WGcbFoxLO4aOvUXgV3Xr7Bfh4jT0ZyIC3UwXQYJKwYBBAGCNxAEMVAwTjA6MQsw
CQYDVQQGEwJVUzESMBAGA1UEChMJSWRlblRydXN0MRcwFQYDVQQDEw5UcnVzdElEIENBIEExNAIQ
QAGYpgQCdfbeJujk4J9zsTBfBgsqhkiG9w0BCRACCzFQoE4wOjELMAkGA1UEBhMCVVMxEjAQBgNV
BAoTCUlkZW5UcnVzdDEXMBUGA1UEAxMOVHJ1c3RJRCBDQSBBMTQCEEABmKYEAnX23ibo5OCfc7Ew
DQYJKoZIhvcNAQELBQAEggEAfl0DdZ865UXQfYxK2qIUBrLbb3Q/fWfAqxL/610oHCGWMKpcPRsY
tsbEuapX71LnH+aqw4G5naOEZSIFqW4y1h23S+PIAVjhJhXl/x4qAt36A7SG+AIGVLzXiDlTScxX
hiKDcwrlyuDUDmMI3LUJZDwTL9all+qvf4r1PEoIpSKHllK0WsyI6BgkNhxTmp9R8XnbYFjGHpPc
L2kX8y4U17q+wMPuPqsyuHedaaSIqXM6w8fV0fZ6Qupnp0kviLOmJ81zehHWtTuyZDXJnCTMr7PM
d5ZAhbbXEsSu9Za3HZosbpxpwoiEjY5GPyDfQpqsGoZhTH7AlUoGQcYVLNDD3QAAAAAAAA==
--Apple-Mail=_30A9DAEE-B948-4756-915E-A4B745BCDCFD--

